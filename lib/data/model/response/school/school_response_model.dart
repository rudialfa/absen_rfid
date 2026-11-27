import 'dart:convert';

class SchoolModel {
  const SchoolModel({
    required this.id,
    required this.name,
    required this.isActive,
    required this.students,
    required this.teachers,
    required this.devices,
    required this.admins,
    required this.hasCardKey,
    this.createdAt,
  });

  final int id;
  final String name;
  final bool isActive;
  final int students;
  final int teachers;
  final int devices;
  final int admins;

  /// Kunci kartu tidak pernah dikirim server, hanya penanda sudah diatur atau belum
  final bool hasCardKey;
  final String? createdAt; // ISO 8601

  factory SchoolModel.fromMap(Map<String, dynamic> json) {
    final id = json['id'];
    final name = json['name'];

    if (id is! int || name is! String) {
      throw const FormatException('Data sekolah tidak lengkap');
    }

    int count(String key) => json[key] is int ? json[key] as int : 0;

    final created = json['created_at'];

    return SchoolModel(
      id: id,
      name: name,
      isActive: json['is_active'] != false,
      students: count('students'),
      teachers: count('teachers'),
      devices: count('devices'),
      admins: count('admins'),
      hasCardKey: json['has_card_key'] == true,
      createdAt: created is String ? created : null,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is SchoolModel &&
      other.id == id &&
      other.name == name &&
      other.isActive == isActive &&
      other.students == students &&
      other.teachers == teachers &&
      other.devices == devices &&
      other.admins == admins &&
      other.hasCardKey == hasCardKey &&
      other.createdAt == createdAt;

  @override
  int get hashCode => Object.hash(
        id,
        name,
        isActive,
        students,
        teachers,
        devices,
        admins,
        hasCardKey,
        createdAt,
      );
}

/// Jawaban GET /api/super/schools
class SchoolListResponseModel {
  const SchoolListResponseModel({required this.success, required this.data});

  final bool success;
  final List<SchoolModel> data;

  factory SchoolListResponseModel.fromJson(String str) =>
      SchoolListResponseModel.fromMap(jsonDecode(str));

  factory SchoolListResponseModel.fromMap(Map<String, dynamic> json) {
    final list = json['data'];

    if (list is! List) {
      throw const FormatException('Daftar sekolah tidak lengkap');
    }

    return SchoolListResponseModel(
      success: json['success'] == true,
      data: list
          .map((e) => SchoolModel.fromMap(Map<String, dynamic>.from(e as Map)))
          .toList(),
    );
  }
}

/// Jawaban PUT sekolah, rotasi kunci, dan isi kunci
class SchoolActionResponseModel {
  const SchoolActionResponseModel({required this.success, required this.data});

  final bool success;
  final SchoolModel data;

  factory SchoolActionResponseModel.fromJson(String str) =>
      SchoolActionResponseModel.fromMap(jsonDecode(str));

  factory SchoolActionResponseModel.fromMap(Map<String, dynamic> json) {
    final data = json['data'];

    if (data is! Map) {
      throw const FormatException('Jawaban sekolah tidak lengkap');
    }

    return SchoolActionResponseModel(
      success: json['success'] == true,
      data: SchoolModel.fromMap(Map<String, dynamic>.from(data)),
    );
  }
}

/// Jawaban POST /api/super/schools: sekolah beserta admin pertamanya.
/// [adminPassword] hanya tampil sekali.
class SchoolCreatedResponseModel {
  const SchoolCreatedResponseModel({
    required this.success,
    required this.school,
    required this.adminName,
    required this.adminEmail,
    required this.adminPassword,
  });

  final bool success;
  final SchoolModel school;
  final String adminName;
  final String adminEmail;
  final String adminPassword;

  factory SchoolCreatedResponseModel.fromJson(String str) =>
      SchoolCreatedResponseModel.fromMap(jsonDecode(str));

  factory SchoolCreatedResponseModel.fromMap(Map<String, dynamic> json) {
    final data = json['data'];
    final admin = json['admin'];

    if (data is! Map || admin is! Map) {
      throw const FormatException('Jawaban sekolah baru tidak lengkap');
    }

    final name = admin['name'];
    final email = admin['email'];
    final password = admin['password'];

    if (name is! String ||
        email is! String ||
        password is! String ||
        password.isEmpty) {
      throw const FormatException('Data admin sekolah baru tidak lengkap');
    }

    return SchoolCreatedResponseModel(
      success: json['success'] == true,
      school: SchoolModel.fromMap(Map<String, dynamic>.from(data)),
      adminName: name,
      adminEmail: email,
      adminPassword: password,
    );
  }
}

class SchoolAdminModel {
  const SchoolAdminModel({
    required this.id,
    required this.name,
    required this.email,
  });

  final int id;
  final String name;
  final String email;

  factory SchoolAdminModel.fromMap(Map<String, dynamic> json) {
    final id = json['id'];
    final name = json['name'];
    final email = json['email'];

    if (id is! int || name is! String || email is! String) {
      throw const FormatException('Data admin sekolah tidak lengkap');
    }

    return SchoolAdminModel(id: id, name: name, email: email);
  }

  @override
  bool operator ==(Object other) =>
      other is SchoolAdminModel &&
      other.id == id &&
      other.name == name &&
      other.email == email;

  @override
  int get hashCode => Object.hash(id, name, email);
}

/// Jawaban GET /api/super/schools/{id}/admins
class SchoolAdminListResponseModel {
  const SchoolAdminListResponseModel(
      {required this.success, required this.data});

  final bool success;
  final List<SchoolAdminModel> data;

  factory SchoolAdminListResponseModel.fromJson(String str) =>
      SchoolAdminListResponseModel.fromMap(jsonDecode(str));

  factory SchoolAdminListResponseModel.fromMap(Map<String, dynamic> json) {
    final list = json['data'];

    if (list is! List) {
      throw const FormatException('Daftar admin sekolah tidak lengkap');
    }

    return SchoolAdminListResponseModel(
      success: json['success'] == true,
      data: list
          .map((e) =>
              SchoolAdminModel.fromMap(Map<String, dynamic>.from(e as Map)))
          .toList(),
    );
  }
}

/// Jawaban POST /api/super/schools/{id}/admins. [password] hanya tampil sekali.
class SchoolAdminCreatedResponseModel {
  const SchoolAdminCreatedResponseModel({
    required this.success,
    required this.admin,
    required this.password,
  });

  final bool success;
  final SchoolAdminModel admin;
  final String password;

  factory SchoolAdminCreatedResponseModel.fromJson(String str) =>
      SchoolAdminCreatedResponseModel.fromMap(jsonDecode(str));

  factory SchoolAdminCreatedResponseModel.fromMap(Map<String, dynamic> json) {
    final data = json['data'];

    if (data is! Map) {
      throw const FormatException('Jawaban admin baru tidak lengkap');
    }

    final password = data['password'];

    if (password is! String || password.isEmpty) {
      throw const FormatException('Password admin baru tidak ada');
    }

    return SchoolAdminCreatedResponseModel(
      success: json['success'] == true,
      admin: SchoolAdminModel.fromMap(Map<String, dynamic>.from(data)),
      password: password,
    );
  }
}
