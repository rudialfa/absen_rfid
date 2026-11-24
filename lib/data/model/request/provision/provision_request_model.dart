import 'dart:convert';

/// Setelan yang dikirim ke ESP32 lewat BLE: {"ssid","pass","api","key"}.
/// Aturan validasi sama dengan sketch 6a, supaya salah isi ketahuan di aplikasi.
class ProvisionRequestModel {
  ProvisionRequestModel({
    required this.ssid,
    required this.pass,
    required String api,
    required String key,
  })  : api = _trimSlash(api.trim()),
        key = key.trim();

  final String ssid;
  final String pass;
  final String api;
  final String key;

  static String _trimSlash(String s) {
    var r = s;
    while (r.endsWith('/')) {
      r = r.substring(0, r.length - 1);
    }
    return r;
  }

  /// Pesan kesalahan pertama, atau null kalau semua valid
  String? validate() {
    if (ssid.isEmpty || utf8.encode(ssid).length > 32) {
      return 'Nama Wi-Fi (SSID) wajib diisi, maksimal 32 karakter.';
    }
    if (utf8.encode(pass).length > 63) {
      return 'Password Wi-Fi maksimal 63 karakter.';
    }
    final scheme = api.startsWith('http://') || api.startsWith('https://');
    if (!scheme || api.length < 12 || api.length > 150) {
      return 'Alamat server harus diawali http:// atau https://.';
    }
    if (key.length < 20 || key.length > 100) {
      return 'Device key harus 20 sampai 100 karakter.';
    }
    return null;
  }

  String toJson() => jsonEncode({
        'ssid': ssid,
        'pass': pass,
        'api': api,
        'key': key,
      });

  List<int> toBytes() => utf8.encode(toJson());

  /// Jangan pernah mencetak password dan key
  @override
  String toString() => 'ProvisionRequestModel(isi disembunyikan)';
}
