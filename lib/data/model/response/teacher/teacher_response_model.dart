import 'dart:convert';

import 'package:flutter/foundation.dart';

class TeacherClassModel {
  const TeacherClassModel({required this.id, required this.name});

  final int id;
  final String name;

  factory TeacherClassModel.fromMap(Map<String, dynamic> json) {
    final id = json['id'];
    final name = json['name'];

    if (id is! int || name is! String) {
      throw const FormatException('Data kelas guru tidak lengkap');
    }

    return TeacherClassModel(id: id, name: name);
  }

  @override
  bool operator ==(Object other) =>
      other is TeacherClassModel && other.id == id && other.name == name;

  @override
  int get hashCode => Object.hash(id, name);
}

class TeacherModel {
  const TeacherModel({
    required this.id,
    required this.userId,
    required this.name,
    required this.email,
    required this.rfidUid,
    required this.isActive,
    required this.hasToken,
    required this.classes,
  });

  final int id;
  final int userId; // dipakai untuk reset password
  final String name;
  final String email;
  final String rfidUid;
  final bool isActive;
  final bool hasToken;
  final List<TeacherClassModel> classes;

  factory TeacherModel.fromMap(Map<String, dynamic> json) {
    final id = json['id'];
    final userId = json['user_id'];
    final name = json['name'];
    final email = json['email'];
    final uid = json['rfid_uid'];
    final classes = json['classes'];

    if (id is! int || name is! String || uid is! String) {
      throw const FormatException('Data guru tidak lengkap');
    }

    return TeacherModel(
      id: id,
      userId: userId is int ? userId : 0,
      name: name,
      email: email is String ? email : '',
      rfidUid: uid,
      isActive: json['is_active'] != false,
      hasToken: json['has_token'] == true,
      classes: classes is List
          ? classes
              .map((e) => TeacherClassModel.fromMap(
                  Map<String, dynamic>.from(e as Map)))
              .toList()
          : const [],
    );
  }

  @override
  bool operator ==(Object other) =>
      other is TeacherModel &&
      other.id == id &&
      other.userId == userId &&
      other.name == name &&
      other.email == email &&
      other.rfidUid == rfidUid &&
      other.isActive == isActive &&
      other.hasToken == hasToken &&
      listEquals(other.classes, classes);

  @override
  int get hashCode => Object.hash(
        id,
        userId,
        name,
        email,
        rfidUid,
        isActive,
        hasToken,
        Object.hashAll(classes),
      );
}

/// Jawaban GET /api/teachers
class TeacherListResponseModel {
  const TeacherListResponseModel({required this.success, required this.data});

  final bool success;
  final List<TeacherModel> data;

  factory TeacherListResponseModel.fromJson(String str) =>
      TeacherListResponseModel.fromMap(jsonDecode(str));

  factory TeacherListResponseModel.fromMap(Map<String, dynamic> json) {
    final list = json['data'];

    if (list is! List) {
      throw const FormatException('Daftar guru tidak lengkap');
    }

    return TeacherListResponseModel(
      success: json['success'] == true,
      data: list
          .map((e) => TeacherModel.fromMap(Map<String, dynamic>.from(e as Map)))
          .toList(),
    );
  }
}

/// Jawaban POST, PUT, dan replace-card.
/// [password] hanya ada saat guru baru dibuat, dan hanya tampil sekali.
class TeacherActionResponseModel {
  const TeacherActionResponseModel({
    required this.success,
    required this.data,
    this.password,
  });

  final bool success;
  final TeacherModel data;
  final String? password;

  factory TeacherActionResponseModel.fromJson(String str) =>
      TeacherActionResponseModel.fromMap(jsonDecode(str));

  factory TeacherActionResponseModel.fromMap(Map<String, dynamic> json) {
    final data = json['data'];

    if (data is! Map) {
      throw const FormatException('Jawaban guru tidak lengkap');
    }

    final password = json['password'];

    return TeacherActionResponseModel(
      success: json['success'] == true,
      data: TeacherModel.fromMap(Map<String, dynamic>.from(data)),
      password: password is String && password.isNotEmpty ? password : null,
    );
  }
}
