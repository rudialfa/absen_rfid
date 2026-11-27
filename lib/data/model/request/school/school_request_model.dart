import 'dart:convert';

/// POST /api/super/schools
class SchoolCreateRequestModel {
  SchoolCreateRequestModel({
    required this.name,
    required this.adminName,
    required this.adminEmail,
  });

  final String name;
  final String adminName;
  final String adminEmail;

  String toJson() => jsonEncode({
        'name': name.trim(),
        'admin_name': adminName.trim(),
        'admin_email': adminEmail.trim().toLowerCase(),
      });
}

/// PUT /api/super/schools/{id}. Yang null tidak dikirim.
class SchoolUpdateRequestModel {
  SchoolUpdateRequestModel({this.name, this.isActive});

  final String? name;
  final bool? isActive;

  String toJson() => jsonEncode({
        if (name != null) 'name': name!.trim(),
        if (isActive != null) 'is_active': isActive,
      });
}

/// POST /api/super/schools/{id}/admins
class SchoolAdminRequestModel {
  SchoolAdminRequestModel({required this.name, required this.email});

  final String name;
  final String email;

  String toJson() => jsonEncode({
        'name': name.trim(),
        'email': email.trim().toLowerCase(),
      });
}

/// PUT /api/super/schools/{id}/card-key
class CardKeyRequestModel {
  CardKeyRequestModel({required this.cardKey});

  final String cardKey;

  /// Pesan kesalahan kalau kunci tidak boleh dipakai, null kalau boleh.
  /// Aturannya sama dengan server.
  static String? problem(String key) {
    final k = key.trim();

    if (!RegExp(r'^[0-9A-Fa-f]{12}$').hasMatch(k)) {
      return 'Kunci kartu harus 12 karakter heksadesimal (0-9, A-F).';
    }

    final up = k.toUpperCase();
    if (up == 'FFFFFFFFFFFF' || up == '000000000000') {
      return 'Kunci kartu tidak boleh FFFFFFFFFFFF atau 000000000000.';
    }

    return null;
  }

  /// Kunci tidak pernah dicetak di log
  String toJson() => jsonEncode({'card_key': cardKey.trim().toUpperCase()});

  @override
  String toString() => 'CardKeyRequestModel(isi disembunyikan)';
}
