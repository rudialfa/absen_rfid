import 'dart:convert';

/// POST /api/teachers
class TeacherCreateRequestModel {
  TeacherCreateRequestModel({
    required this.name,
    required this.email,
    required this.rfidUid,
    this.classIds = const [],
  });

  final String name;
  final String email;
  final String rfidUid;
  final List<int> classIds;

  String toJson() => jsonEncode({
        'name': name.trim(),
        'email': email.trim().toLowerCase(),
        'rfid_uid': rfidUid.trim().toUpperCase(),
        'class_ids': classIds,
      });
}

/// PUT /api/teachers/{id}. Yang null tidak dikirim. UID kartu tidak bisa
/// diubah di sini (pakai ganti kartu).
class TeacherUpdateRequestModel {
  TeacherUpdateRequestModel({this.name, this.isActive, this.classIds});

  final String? name;
  final bool? isActive;
  final List<int>? classIds;

  String toJson() => jsonEncode({
        if (name != null) 'name': name!.trim(),
        if (isActive != null) 'is_active': isActive,
        if (classIds != null) 'class_ids': classIds,
      });
}
