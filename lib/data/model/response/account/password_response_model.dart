import 'dart:convert';

/// Jawaban reset password (POST /api/users/{id}/reset-password dan
/// POST /api/super/admins/{id}/reset-password). Password hanya tampil sekali.
class PasswordResponseModel {
  const PasswordResponseModel({required this.success, required this.password});

  final bool success;
  final String password;

  factory PasswordResponseModel.fromJson(String str) =>
      PasswordResponseModel.fromMap(jsonDecode(str));

  factory PasswordResponseModel.fromMap(Map<String, dynamic> json) {
    final password = json['password'];

    if (password is! String || password.isEmpty) {
      throw const FormatException('Jawaban reset password tidak lengkap');
    }

    return PasswordResponseModel(
      success: json['success'] == true,
      password: password,
    );
  }
}
