/// ESP32 yang ditemukan saat pemindaian BLE
class BleDeviceModel {
  const BleDeviceModel({
    required this.id,
    required this.name,
    required this.rssi,
  });

  final String id;
  final String name;
  final int rssi;

  @override
  bool operator ==(Object other) =>
      other is BleDeviceModel &&
      other.id == id &&
      other.name == name &&
      other.rssi == rssi;

  @override
  int get hashCode => Object.hash(id, name, rssi);
}

enum ProvisionStatusType { authOk, authFail, locked, saved, error, unknown }

/// Balasan notifikasi dari ESP32 (karakteristik status)
class ProvisionStatusModel {
  const ProvisionStatusModel(this.type, this.raw, {this.attempts = 0});

  final ProvisionStatusType type;
  final String raw;
  final int attempts;

  factory ProvisionStatusModel.parse(String text) {
    final s = text.trim();

    if (s == 'AUTH_OK') {
      return ProvisionStatusModel(ProvisionStatusType.authOk, s);
    }
    if (s == 'LOCKED') {
      return ProvisionStatusModel(ProvisionStatusType.locked, s);
    }
    if (s == 'SAVED') {
      return ProvisionStatusModel(ProvisionStatusType.saved, s);
    }
    if (s.startsWith('AUTH_FAIL')) {
      final n = int.tryParse(s.split(':').last) ?? 1;
      return ProvisionStatusModel(ProvisionStatusType.authFail, s, attempts: n);
    }
    if (s.startsWith('ERR:')) {
      return ProvisionStatusModel(ProvisionStatusType.error, s);
    }
    return ProvisionStatusModel(ProvisionStatusType.unknown, s);
  }

  String get message {
    switch (type) {
      case ProvisionStatusType.authOk:
        return 'PIN benar.';
      case ProvisionStatusType.authFail:
        return 'PIN salah ($attempts dari 3).';
      case ProvisionStatusType.locked:
        return 'PIN diganti karena salah 3 kali. Baca PIN baru di LCD.';
      case ProvisionStatusType.saved:
        return 'Setelan tersimpan. ESP32 menyalakan ulang dan menyambung ke Wi-Fi.';
      case ProvisionStatusType.error:
        return _errorMessage(raw.length > 4 ? raw.substring(4) : '');
      case ProvisionStatusType.unknown:
        return 'Balasan tidak dikenal dari ESP32.';
    }
  }

  static String _errorMessage(String code) {
    switch (code) {
      case 'NOT_AUTH':
        return 'PIN belum dimasukkan.';
      case 'JSON':
        return 'Format setelan rusak. Coba kirim ulang.';
      case 'SSID':
        return 'Nama Wi-Fi ditolak ESP32 (1 sampai 32 karakter).';
      case 'PASS':
        return 'Password Wi-Fi ditolak ESP32 (maksimal 63 karakter).';
      case 'API':
        return 'Alamat server ditolak ESP32. Harus diawali http:// atau https://.';
      case 'KEY':
        return 'Device key ditolak ESP32 (20 sampai 100 karakter).';
      default:
        return 'ESP32 menolak setelan ($code).';
    }
  }
}
