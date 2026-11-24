import 'dart:async';
import 'dart:convert';

import 'package:absensi/data/model/response/provision/provision_response_model.dart';
import 'package:dartz/dartz.dart';
// Unit dari dartz yang dipakai (Either<String, Unit>), jadi yang dari BLE disembunyikan
import 'package:flutter_reactive_ble/flutter_reactive_ble.dart' hide Unit;
import 'package:permission_handler/permission_handler.dart';

/// Kegagalan internal dengan pesan siap tampil. Tidak keluar dari datasource:
/// semua method publik mengembalikan Either<String, T> seperti datasource lain.
class _BleFailure implements Exception {
  const _BleFailure(this.message);

  final String message;
}

/// Datasource BLE untuk setup ESP32 (flutter_reactive_ble, BSD-3).
/// UUID sama dengan sketch 6a.
class BleProvisionDatasource {
  BleProvisionDatasource({FlutterReactiveBle? ble})
      : _ble = ble ?? FlutterReactiveBle();

  final FlutterReactiveBle _ble;

  static final Uuid _service =
      Uuid.parse('a1b20001-5d3e-4c6a-9f10-7c2b8e4d1a00');
  static final Uuid _authUuid =
      Uuid.parse('a1b20002-5d3e-4c6a-9f10-7c2b8e4d1a00');
  static final Uuid _configUuid =
      Uuid.parse('a1b20003-5d3e-4c6a-9f10-7c2b8e4d1a00');
  static final Uuid _statusUuid =
      Uuid.parse('a1b20004-5d3e-4c6a-9f10-7c2b8e4d1a00');

  final _statusCtrl = StreamController<String>.broadcast();
  final _discCtrl = StreamController<void>.broadcast();

  StreamSubscription<ConnectionStateUpdate>? _connSub;
  StreamSubscription<List<int>>? _notifySub;
  String? _deviceId;
  int _mtu = 23;

  /// Terpicu kalau koneksi ke ESP32 putus di luar kehendak aplikasi
  Stream<void> get onDisconnected => _discCtrl.stream;

  /// Ukuran maksimal satu tulisan (MTU dikurangi 3 byte header)
  int get maxPayload => _mtu - 3;

  QualifiedCharacteristic _char(Uuid c, String deviceId) =>
      QualifiedCharacteristic(
        serviceId: _service,
        characteristicId: c,
        deviceId: deviceId,
      );

  Future<BleStatus> _readStatus() async {
    try {
      return await _ble.statusStream
          .firstWhere((s) => s != BleStatus.unknown)
          .timeout(const Duration(seconds: 3));
    } on TimeoutException {
      return _ble.status;
    }
  }

  // Izin dan status Bluetooth HP
  Future<Either<String, Unit>> ensureReady() async {
    await [Permission.bluetoothScan, Permission.bluetoothConnect].request();
    await Future<void>.delayed(const Duration(milliseconds: 500));

    var status = await _readStatus();

    // HP Android 11 ke bawah memakai izin Lokasi untuk memindai BLE
    if (status == BleStatus.unauthorized) {
      await Permission.locationWhenInUse.request();
      await Future<void>.delayed(const Duration(milliseconds: 500));
      status = await _readStatus();
    }

    switch (status) {
      case BleStatus.ready:
        return Right<String, Unit>(unit);
      case BleStatus.poweredOff:
        return Left<String, Unit>(
          'Bluetooth HP mati. Nyalakan Bluetooth lalu coba lagi.',
        );
      case BleStatus.unauthorized:
        return Left<String, Unit>(
          'Izin Bluetooth ditolak. Izinkan "Perangkat sekitar" untuk aplikasi '
          'ini di pengaturan HP, lalu tutup dan buka lagi aplikasinya.',
        );
      case BleStatus.locationServicesDisabled:
        return Left<String, Unit>(
            'Aktifkan Lokasi (GPS) di HP, lalu coba lagi.');
      case BleStatus.unsupported:
        return Left<String, Unit>(
            'HP ini tidak mendukung Bluetooth Low Energy.');
      default:
        return Left<String, Unit>(
            'Bluetooth belum siap. Coba lagi sebentar lagi.');
    }
  }

  // Memindai ESP32 yang mengiklankan service setup
  Stream<BleDeviceModel> scan() {
    return _ble.scanForDevices(
      withServices: [_service],
      scanMode: ScanMode.lowLatency,
      requireLocationServicesEnabled: false,
    ).map(
      (d) => BleDeviceModel(
        id: d.id,
        name: d.name.isEmpty ? 'ABSEN' : d.name,
        rssi: d.rssi,
      ),
    );
  }

  // Sambung, minta MTU, lalu aktifkan notifikasi status
  Future<Either<String, Unit>> connect(String id) async {
    await disconnect();

    try {
      await _connect(id);
      return Right<String, Unit>(unit);
    } on _BleFailure catch (e) {
      await disconnect();
      return Left<String, Unit>(e.message);
    } catch (_) {
      await disconnect();
      return Left<String, Unit>('Gagal tersambung ke ESP32. Coba lagi.');
    }
  }

  Future<void> _connect(String id) async {
    const failMessage = 'Gagal tersambung ke ESP32. Coba lagi.';
    final ready = Completer<void>();

    _connSub = _ble
        .connectToDevice(
      id: id,
      connectionTimeout: const Duration(seconds: 12),
    )
        .listen(
      (update) {
        switch (update.connectionState) {
          case DeviceConnectionState.connected:
            if (!ready.isCompleted) ready.complete();
          case DeviceConnectionState.disconnected:
            if (!ready.isCompleted) {
              ready.completeError(const _BleFailure(failMessage));
            } else {
              _discCtrl.add(null);
            }
          default:
            break;
        }
      },
      onError: (Object _) {
        if (!ready.isCompleted) {
          ready.completeError(const _BleFailure(failMessage));
        } else {
          _discCtrl.add(null);
        }
      },
    );

    await ready.future.timeout(
      const Duration(seconds: 15),
      onTimeout: () => throw const _BleFailure(failMessage),
    );

    _deviceId = id;

    // Android: minta paket lebih besar. Kalau gagal, pakai ukuran terkecil
    // dan bloc akan menolak data yang terlalu panjang.
    try {
      _mtu = await _ble.requestMtu(deviceId: id, mtu: 247);
    } catch (_) {
      _mtu = 23;
    }

    _notifySub = _ble.subscribeToCharacteristic(_char(_statusUuid, id)).listen(
          (data) => _statusCtrl.add(utf8.decode(data, allowMalformed: true)),
          onError: (Object _) {},
        );

    // Beri waktu agar notifikasi aktif sebelum menulis PIN
    await Future<void>.delayed(const Duration(milliseconds: 400));
  }

  // Tulis PIN ke karakteristik auth, tunggu AUTH_OK / AUTH_FAIL / LOCKED
  Future<Either<String, ProvisionStatusModel>> sendPin(String pin) {
    return _request(
      _authUuid,
      utf8.encode(pin),
      (s) => s == 'AUTH_OK' || s.startsWith('AUTH_FAIL') || s == 'LOCKED',
    );
  }

  // Tulis JSON setelan ke karakteristik config, tunggu SAVED / ERR:xxx
  Future<Either<String, ProvisionStatusModel>> sendConfig(List<int> data) {
    return _request(
      _configUuid,
      data,
      (s) => s == 'SAVED' || s.startsWith('ERR:'),
    );
  }

  Future<Either<String, ProvisionStatusModel>> _request(
    Uuid characteristic,
    List<int> data,
    bool Function(String) isDone,
  ) async {
    final id = _deviceId;
    if (id == null) {
      return Left<String, ProvisionStatusModel>('Belum tersambung ke ESP32.');
    }

    final reply = Completer<String>();
    final sub = _statusCtrl.stream.listen((s) {
      if (isDone(s) && !reply.isCompleted) reply.complete(s);
    });

    try {
      await _ble.writeCharacteristicWithResponse(
        _char(characteristic, id),
        value: data,
      );

      final raw = await reply.future.timeout(
        const Duration(seconds: 8),
        onTimeout: () =>
            throw const _BleFailure('ESP32 tidak membalas. Coba lagi.'),
      );
      return Right<String, ProvisionStatusModel>(
          ProvisionStatusModel.parse(raw));
    } on _BleFailure catch (e) {
      return Left<String, ProvisionStatusModel>(e.message);
    } catch (_) {
      return Left<String, ProvisionStatusModel>(
        'Gagal mengirim ke ESP32. Coba lagi.',
      );
    } finally {
      await sub.cancel();
    }
  }

  Future<void> disconnect() async {
    await _notifySub?.cancel();
    _notifySub = null;
    await _connSub?.cancel();
    _connSub = null;
    _deviceId = null;
  }

  Future<void> dispose() async {
    await disconnect();
    await _statusCtrl.close();
    await _discCtrl.close();
  }
}
