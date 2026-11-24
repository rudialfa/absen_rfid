import 'dart:async';
import 'dart:convert';

import 'package:absensi/data/datasources/ble_provision_datasource.dart';
import 'package:absensi/data/model/request/provision/provision_request_model.dart';
import 'package:absensi/data/model/response/provision/provision_response_model.dart';
import 'package:absensi/presentation/bloc/provision/provision_bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';

const _key40 = 'KEY-UJI-1234567890-ABCDEFGHIJKLMNOPQRST';

const _device = BleDeviceModel(id: 'AA:BB', name: 'ABSEN-C857', rssi: -40);

ProvisionRequestModel _request({
  String ssid = 'WifiSekolah',
  String pass = 'rahasia123',
  String api = 'http://192.168.1.137:8000/',
  String key = _key40,
}) =>
    ProvisionRequestModel(ssid: ssid, pass: pass, api: api, key: key);

/// Datasource palsu: hasilnya diatur tes, tanpa Bluetooth sungguhan
class FakeDatasource implements BleProvisionDatasource {
  final disc = StreamController<void>.broadcast();
  final scanCtrl = StreamController<BleDeviceModel>.broadcast();

  String? readyError;
  String? connectError;
  final pinReplies = <ProvisionStatusModel>[];
  ProvisionStatusModel configReply = ProvisionStatusModel.parse('SAVED');
  int payloadLimit = 244;

  int scanCalls = 0;
  int pinCalls = 0;
  int configCalls = 0;
  int disconnectCalls = 0;
  List<int>? lastConfig;

  @override
  Stream<void> get onDisconnected => disc.stream;

  @override
  int get maxPayload => payloadLimit;

  @override
  Future<Either<String, Unit>> ensureReady() async {
    final e = readyError;
    return e == null ? Right<String, Unit>(unit) : Left<String, Unit>(e);
  }

  @override
  Stream<BleDeviceModel> scan() {
    scanCalls++;
    return scanCtrl.stream;
  }

  @override
  Future<Either<String, Unit>> connect(String id) async {
    final e = connectError;
    return e == null ? Right<String, Unit>(unit) : Left<String, Unit>(e);
  }

  @override
  Future<Either<String, ProvisionStatusModel>> sendPin(String pin) async {
    pinCalls++;
    return Right<String, ProvisionStatusModel>(pinReplies.removeAt(0));
  }

  @override
  Future<Either<String, ProvisionStatusModel>> sendConfig(
    List<int> data,
  ) async {
    configCalls++;
    lastConfig = data;
    return Right<String, ProvisionStatusModel>(configReply);
  }

  @override
  Future<void> disconnect() async {
    disconnectCalls++;
  }

  @override
  Future<void> dispose() async {
    await disc.close();
    await scanCtrl.close();
  }
}

final _blocs = <ProvisionBloc>[];

ProvisionBloc _make(FakeDatasource ds) {
  final b = ProvisionBloc(ds, scanDuration: const Duration(seconds: 30));
  _blocs.add(b);
  return b;
}

Future<void> _add(ProvisionBloc b, ProvisionEvent e) async {
  b.add(e);
  await pumpEventQueue();
}

/// Sampai langkah memasukkan PIN
Future<ProvisionBloc> _atPin(FakeDatasource ds) async {
  final b = _make(ds);
  await _add(b, const ProvisionEvent.scan());
  ds.scanCtrl.add(_device);
  await pumpEventQueue();
  await _add(b, const ProvisionEvent.stopScan());
  await _add(b, const ProvisionEvent.select(_device));
  return b;
}

/// Sampai langkah mengisi setelan
Future<ProvisionBloc> _atConfig(FakeDatasource ds) async {
  ds.pinReplies.add(ProvisionStatusModel.parse('AUTH_OK'));
  final b = await _atPin(ds);
  await _add(b, const ProvisionEvent.submitPin('123456'));
  return b;
}

String _message(ProvisionState s) => s.maybeWhen<String>(
      found: (_, m) => m ?? '',
      needPin: (_, m) => m ?? '',
      needConfig: (_, m) => m ?? '',
      failed: (m) => m,
      done: (m) => m,
      orElse: () => '',
    );

void main() {
  tearDown(() async {
    for (final b in _blocs) {
      await b.close();
    }
    _blocs.clear();
  });

  group('ProvisionRequestModel', () {
    test('data benar dinyatakan valid', () {
      expect(_request().validate(), isNull);
    });

    test('garis miring di akhir alamat dibuang, isi dikirim sebagai JSON', () {
      final r = _request(api: ' http://192.168.1.137:8000// ');

      expect(r.api, 'http://192.168.1.137:8000');
      expect(jsonDecode(utf8.decode(r.toBytes())), {
        'ssid': 'WifiSekolah',
        'pass': 'rahasia123',
        'api': 'http://192.168.1.137:8000',
        'key': _key40,
      });
    });

    test('SSID kosong ditolak', () {
      expect(_request(ssid: '').validate(), isNotNull);
    });

    test('SSID lebih dari 32 byte ditolak', () {
      expect(_request(ssid: 'a' * 33).validate(), isNotNull);
    });

    test('password lebih dari 63 byte ditolak, kosong boleh (Wi-Fi terbuka)',
        () {
      expect(_request(pass: 'a' * 64).validate(), isNotNull);
      expect(_request(pass: '').validate(), isNull);
    });

    test('alamat tanpa http atau https ditolak', () {
      expect(_request(api: '192.168.1.137:8000').validate(), isNotNull);
      expect(_request(api: 'https://absen.contoh.id').validate(), isNull);
    });

    test('key terlalu pendek ditolak', () {
      expect(_request(key: 'abc').validate(), isNotNull);
    });

    test('toString tidak membocorkan password dan key', () {
      final text = _request().toString();

      expect(text, isNot(contains('rahasia123')));
      expect(text, isNot(contains(_key40)));
    });
  });

  group('ProvisionStatusModel', () {
    test('AUTH_OK, SAVED, dan LOCKED dikenali', () {
      expect(
        ProvisionStatusModel.parse('AUTH_OK').type,
        ProvisionStatusType.authOk,
      );
      expect(
        ProvisionStatusModel.parse(' SAVED\n').type,
        ProvisionStatusType.saved,
      );
      expect(
        ProvisionStatusModel.parse('LOCKED').type,
        ProvisionStatusType.locked,
      );
    });

    test('AUTH_FAIL membawa jumlah percobaan', () {
      final s = ProvisionStatusModel.parse('AUTH_FAIL:2');

      expect(s.type, ProvisionStatusType.authFail);
      expect(s.attempts, 2);
      expect(s.message, 'PIN salah (2 dari 3).');
    });

    test('ERR:xxx menjadi pesan yang bisa dibaca', () {
      final s = ProvisionStatusModel.parse('ERR:KEY');

      expect(s.type, ProvisionStatusType.error);
      expect(s.message, contains('Device key'));
      expect(
          ProvisionStatusModel.parse('ERR:NOT_AUTH').message, contains('PIN'));
    });

    test('balasan asing ditandai unknown', () {
      expect(
        ProvisionStatusModel.parse('???').type,
        ProvisionStatusType.unknown,
      );
    });
  });

  group('ProvisionBloc', () {
    test('pemindaian: perangkat muncul, stopScan menuju found', () async {
      final ds = FakeDatasource();
      final b = _make(ds);

      await _add(b, const ProvisionEvent.scan());
      expect(b.state, const ProvisionState.scanning([]));

      ds.scanCtrl.add(_device);
      await pumpEventQueue();
      expect(b.state, const ProvisionState.scanning([_device]));

      await _add(b, const ProvisionEvent.stopScan());
      expect(b.state, const ProvisionState.found([_device]));
    });

    test('Bluetooth belum siap: pesan tampil, pemindaian tidak dimulai',
        () async {
      final ds = FakeDatasource()..readyError = 'Bluetooth HP mati.';
      final b = _make(ds);

      await _add(b, const ProvisionEvent.scan());

      expect(b.state, const ProvisionState.failed('Bluetooth HP mati.'));
      expect(ds.scanCalls, 0);
    });

    test('tidak ada perangkat ditemukan: pesan jelas', () async {
      final b = _make(FakeDatasource());

      await _add(b, const ProvisionEvent.scan());
      await _add(b, const ProvisionEvent.stopScan());

      expect(_message(b.state), contains('tidak ditemukan'));
    });

    test('memilih perangkat: tersambung lalu minta PIN', () async {
      final b = await _atPin(FakeDatasource());

      expect(b.state, const ProvisionState.needPin(_device));
    });

    test('gagal tersambung: kembali ke daftar dengan pesan', () async {
      final ds = FakeDatasource();
      final b = _make(ds);
      await _add(b, const ProvisionEvent.scan());
      ds.scanCtrl.add(_device);
      await pumpEventQueue();
      await _add(b, const ProvisionEvent.stopScan());

      ds.connectError = 'Gagal tersambung ke ESP32. Coba lagi.';
      await _add(b, const ProvisionEvent.select(_device));

      expect(
        b.state,
        const ProvisionState.found(
          [_device],
          message: 'Gagal tersambung ke ESP32. Coba lagi.',
        ),
      );
    });

    test('PIN bukan 6 digit: ditolak tanpa menghubungi ESP32', () async {
      final ds = FakeDatasource();
      final b = await _atPin(ds);

      await _add(b, const ProvisionEvent.submitPin('12'));

      expect(
        b.state,
        const ProvisionState.needPin(_device, message: 'PIN harus 6 digit.'),
      );
      expect(ds.pinCalls, 0);
    });

    test('PIN salah sekali: tetap di langkah PIN', () async {
      final ds = FakeDatasource()
        ..pinReplies.add(ProvisionStatusModel.parse('AUTH_FAIL:1'));
      final b = await _atPin(ds);

      await _add(b, const ProvisionEvent.submitPin('000000'));

      expect(
        b.state,
        const ProvisionState.needPin(
          _device,
          message: 'PIN salah (1 dari 3).',
        ),
      );
    });

    test('PIN salah 3 kali: putus dan kembali ke awal', () async {
      final ds = FakeDatasource()
        ..pinReplies.add(ProvisionStatusModel.parse('AUTH_FAIL:3'));
      final b = await _atPin(ds);

      await _add(b, const ProvisionEvent.submitPin('000000'));

      expect(_message(b.state), contains('3 kali'));
      expect(
        b.state.maybeWhen(failed: (_) => true, orElse: () => false),
        isTrue,
      );
      expect(ds.disconnectCalls, greaterThan(0));
    });

    test('PIN benar: lanjut ke setelan', () async {
      final b = await _atConfig(FakeDatasource());

      expect(b.state, const ProvisionState.needConfig(_device));
    });

    test('koneksi putus saat menunggu PIN: kembali ke awal', () async {
      final ds = FakeDatasource();
      final b = await _atPin(ds);

      ds.disc.add(null);
      await pumpEventQueue();

      expect(
        b.state,
        const ProvisionState.failed(
          'Koneksi ke ESP32 terputus. Cari perangkat lagi.',
        ),
      );
    });

    test('setelan tidak valid: ditolak tanpa mengirim', () async {
      final ds = FakeDatasource();
      final b = await _atConfig(ds);

      await _add(b, ProvisionEvent.send(_request(ssid: '')));

      expect(_message(b.state), isNotEmpty);
      expect(
        b.state.maybeWhen(needConfig: (_, __) => true, orElse: () => false),
        isTrue,
      );
      expect(ds.configCalls, 0);
    });

    test('setelan benar: terkirim dan selesai', () async {
      final ds = FakeDatasource();
      final b = await _atConfig(ds);

      await _add(b, ProvisionEvent.send(_request()));

      expect(
        b.state,
        ProvisionState.done(ProvisionStatusModel.parse('SAVED').message),
      );
      expect(ds.configCalls, 1);
      expect(jsonDecode(utf8.decode(ds.lastConfig!))['ssid'], 'WifiSekolah');
    });

    test('data lebih panjang dari MTU: ditolak dengan penjelasan', () async {
      final ds = FakeDatasource()..payloadLimit = 50;
      final b = await _atConfig(ds);

      await _add(b, ProvisionEvent.send(_request()));

      expect(_message(b.state), contains('terlalu panjang'));
      expect(ds.configCalls, 0);
    });

    test('ESP32 menolak setelan: pesan dari ESP32 tampil', () async {
      final ds = FakeDatasource()
        ..configReply = ProvisionStatusModel.parse('ERR:KEY');
      final b = await _atConfig(ds);

      await _add(b, ProvisionEvent.send(_request()));

      expect(
        b.state,
        ProvisionState.needConfig(
          _device,
          message: ProvisionStatusModel.parse('ERR:KEY').message,
        ),
      );
    });

    test('batal: koneksi diputus dan kembali ke daftar', () async {
      final ds = FakeDatasource();
      final b = await _atPin(ds);

      await _add(b, const ProvisionEvent.cancel());

      expect(b.state, const ProvisionState.found([_device]));
      expect(ds.disconnectCalls, greaterThan(0));
    });

    test('reset: semua dihentikan dan kembali ke awal', () async {
      final ds = FakeDatasource();
      final b = await _atPin(ds);

      await _add(b, const ProvisionEvent.reset());

      expect(b.state, const ProvisionState.initial());
      expect(ds.disconnectCalls, greaterThan(0));
    });
  });
}
