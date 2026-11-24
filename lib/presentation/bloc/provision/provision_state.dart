part of 'provision_bloc.dart';

@freezed
class ProvisionState with _$ProvisionState {
  /// Awal, belum mencari
  const factory ProvisionState.initial() = _Initial;

  /// Sedang memindai. [devices] bertambah selama pemindaian.
  const factory ProvisionState.scanning(List<BleDeviceModel> devices) =
      _Scanning;

  /// Pemindaian selesai dan ada perangkat. [message] terisi kalau sambungan gagal.
  const factory ProvisionState.found(
    List<BleDeviceModel> devices, {
    String? message,
  }) = _Found;

  const factory ProvisionState.connecting(BleDeviceModel device) = _Connecting;

  /// Menunggu PIN dari LCD. [message] terisi kalau PIN salah.
  const factory ProvisionState.needPin(
    BleDeviceModel device, {
    String? message,
  }) = _NeedPin;

  const factory ProvisionState.checkingPin(BleDeviceModel device) =
      _CheckingPin;

  /// PIN benar, menunggu setelan diisi. [message] terisi kalau ditolak.
  const factory ProvisionState.needConfig(
    BleDeviceModel device, {
    String? message,
  }) = _NeedConfig;

  const factory ProvisionState.sending(BleDeviceModel device) = _Sending;

  /// Gagal sampai harus mulai dari pencarian lagi
  const factory ProvisionState.failed(String message) = _Failed;

  /// Setelan tersimpan di ESP32
  const factory ProvisionState.done(String message) = _Done;
}
