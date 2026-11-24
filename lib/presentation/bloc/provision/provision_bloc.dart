import 'dart:async';

import 'package:absensi/data/datasources/ble_provision_datasource.dart';
import 'package:absensi/data/model/request/provision/provision_request_model.dart';
import 'package:absensi/data/model/response/provision/provision_response_model.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'provision_event.dart';
part 'provision_state.dart';
part 'provision_bloc.freezed.dart';

class ProvisionBloc extends Bloc<ProvisionEvent, ProvisionState> {
  final BleProvisionDatasource datasource;
  final Duration scanDuration;

  static const _pinLimit = 3;

  StreamSubscription<void>? _discSub;
  StreamSubscription<BleDeviceModel>? _scanSub;
  Timer? _scanTimer;
  final Map<String, BleDeviceModel> _found = {};

  ProvisionBloc(
    this.datasource, {
    this.scanDuration = const Duration(seconds: 15),
  }) : super(const _Initial()) {
    on<_Scan>(_onScan);
    on<_StopScan>(_onStopScan);
    on<_Select>(_onSelect);
    on<_SubmitPin>(_onSubmitPin);
    on<_Send>(_onSend);
    on<_Cancel>(_onCancel);
    on<_Reset>(_onReset);
    on<_DeviceFound>(_onDeviceFound);
    on<_ScanFailed>(_onScanFailed);
    on<_Lost>(_onLost);

    _discSub = datasource.onDisconnected.listen((_) => _post(const _Lost()));
  }

  void _post(ProvisionEvent event) {
    if (!isClosed) add(event);
  }

  bool get _scanning =>
      state.maybeWhen(scanning: (_) => true, orElse: () => false);

  List<BleDeviceModel> _sorted() {
    final list = _found.values.toList()
      ..sort((a, b) => b.rssi.compareTo(a.rssi));
    return list;
  }

  Future<void> _cancelScan() async {
    _scanTimer?.cancel();
    _scanTimer = null;
    await _scanSub?.cancel();
    _scanSub = null;
  }

  Future<void> _onScan(
    _Scan event,
    Emitter<ProvisionState> emit,
  ) async {
    if (_scanning) return; // cegah dobel tekan

    await _cancelScan();
    _found.clear();
    emit(const ProvisionState.scanning([]));

    final ready = await datasource.ensureReady();
    if (isClosed) return;

    final failure = ready.fold<String?>((l) => l, (_) => null);
    if (failure != null) {
      emit(ProvisionState.failed(failure));
      return;
    }

    _scanSub = datasource.scan().listen(
          (d) => _post(ProvisionEvent.deviceFound(d)),
          onError: (Object _) => _post(const _ScanFailed()),
        );
    _scanTimer = Timer(scanDuration, () => _post(const _StopScan()));
  }

  void _onDeviceFound(
    _DeviceFound event,
    Emitter<ProvisionState> emit,
  ) {
    if (!_scanning) return;

    _found[event.device.id] = event.device;
    emit(ProvisionState.scanning(_sorted()));
  }

  Future<void> _onScanFailed(
    _ScanFailed event,
    Emitter<ProvisionState> emit,
  ) async {
    await _cancelScan();
    if (!_scanning) return;

    emit(const ProvisionState.failed('Pemindaian Bluetooth gagal. Coba lagi.'));
  }

  Future<void> _onStopScan(
    _StopScan event,
    Emitter<ProvisionState> emit,
  ) async {
    await _cancelScan();
    if (!_scanning) return;

    if (_found.isEmpty) {
      emit(
        const ProvisionState.failed(
          'Perangkat tidak ditemukan. Pastikan ESP32 menyala dan LCD '
          'menampilkan PIN.',
        ),
      );
    } else {
      emit(ProvisionState.found(_sorted()));
    }
  }

  Future<void> _onSelect(
    _Select event,
    Emitter<ProvisionState> emit,
  ) async {
    await _cancelScan();
    emit(ProvisionState.connecting(event.device));

    final res = await datasource.connect(event.device.id);
    if (isClosed) return;

    res.fold(
      (l) => emit(ProvisionState.found(_sorted(), message: l)),
      (_) => emit(ProvisionState.needPin(event.device)),
    );
  }

  Future<void> _onSubmitPin(
    _SubmitPin event,
    Emitter<ProvisionState> emit,
  ) async {
    final device = state.maybeWhen<BleDeviceModel?>(
      needPin: (d, _) => d,
      orElse: () => null,
    );
    if (device == null) return; // hanya saat menunggu PIN, cegah dobel tekan

    if (!RegExp(r'^\d{6}$').hasMatch(event.pin)) {
      emit(ProvisionState.needPin(device, message: 'PIN harus 6 digit.'));
      return;
    }

    emit(ProvisionState.checkingPin(device));

    final res = await datasource.sendPin(event.pin);
    if (isClosed) return;

    await res.fold(
      (l) async => emit(ProvisionState.needPin(device, message: l)),
      (st) async {
        switch (st.type) {
          case ProvisionStatusType.authOk:
            emit(ProvisionState.needConfig(device));
          case ProvisionStatusType.authFail when st.attempts < _pinLimit:
            emit(ProvisionState.needPin(device, message: st.message));
          case ProvisionStatusType.authFail:
          case ProvisionStatusType.locked:
            await datasource.disconnect();
            emit(
              const ProvisionState.failed(
                'PIN salah 3 kali. PIN di LCD sudah berganti: cari perangkat '
                'lagi dan masukkan PIN yang baru.',
              ),
            );
          default:
            emit(ProvisionState.needPin(device, message: st.message));
        }
      },
    );
  }

  Future<void> _onSend(
    _Send event,
    Emitter<ProvisionState> emit,
  ) async {
    final device = state.maybeWhen<BleDeviceModel?>(
      needConfig: (d, _) => d,
      orElse: () => null,
    );
    if (device == null) return; // hanya saat mengisi setelan, cegah dobel tekan

    final problem = event.request.validate();
    if (problem != null) {
      emit(ProvisionState.needConfig(device, message: problem));
      return;
    }

    final bytes = event.request.toBytes();
    if (bytes.length > datasource.maxPayload) {
      emit(
        ProvisionState.needConfig(
          device,
          message: 'Data setelan terlalu panjang untuk koneksi BLE ini '
              '(${bytes.length} byte, maksimal ${datasource.maxPayload}). '
              'Perpendek alamat server atau nama Wi-Fi.',
        ),
      );
      return;
    }

    emit(ProvisionState.sending(device));

    final res = await datasource.sendConfig(bytes);
    if (isClosed) return;

    res.fold(
      (l) => emit(ProvisionState.needConfig(device, message: l)),
      (st) => emit(
        st.type == ProvisionStatusType.saved
            ? ProvisionState.done(st.message)
            : ProvisionState.needConfig(device, message: st.message),
      ),
    );
  }

  Future<void> _onCancel(
    _Cancel event,
    Emitter<ProvisionState> emit,
  ) async {
    await datasource.disconnect();

    emit(
      _found.isEmpty
          ? const ProvisionState.initial()
          : ProvisionState.found(_sorted()),
    );
  }

  Future<void> _onReset(
    _Reset event,
    Emitter<ProvisionState> emit,
  ) async {
    await _cancelScan();
    await datasource.disconnect();
    _found.clear();

    emit(const ProvisionState.initial());
  }

  void _onLost(
    _Lost event,
    Emitter<ProvisionState> emit,
  ) {
    final connected = state.maybeWhen(
      connecting: (_) => true,
      needPin: (_, __) => true,
      checkingPin: (_) => true,
      needConfig: (_, __) => true,
      orElse: () => false,
    );
    if (!connected) return;

    emit(
      const ProvisionState.failed(
        'Koneksi ke ESP32 terputus. Cari perangkat lagi.',
      ),
    );
  }

  @override
  Future<void> close() async {
    await _discSub?.cancel();
    await _cancelScan();
    await datasource.dispose();
    return super.close();
  }
}
