part of 'provision_bloc.dart';

@freezed
class ProvisionEvent with _$ProvisionEvent {
  /// Dari layar
  const factory ProvisionEvent.scan() = _Scan;
  const factory ProvisionEvent.stopScan() = _StopScan;
  const factory ProvisionEvent.select(BleDeviceModel device) = _Select;
  const factory ProvisionEvent.submitPin(String pin) = _SubmitPin;
  const factory ProvisionEvent.send(ProvisionRequestModel request) = _Send;

  /// Batal: putus koneksi, kembali ke daftar perangkat
  const factory ProvisionEvent.cancel() = _Cancel;

  /// Layar dibuka atau ditutup: hentikan semuanya, mulai dari awal
  const factory ProvisionEvent.reset() = _Reset;

  /// Internal: dikirim bloc sendiri dari aliran BLE
  const factory ProvisionEvent.deviceFound(BleDeviceModel device) =
      _DeviceFound;
  const factory ProvisionEvent.scanFailed() = _ScanFailed;
  const factory ProvisionEvent.lost() = _Lost;
}
