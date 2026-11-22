import 'dart:convert';

import 'package:absensi/data/model/response/student/student_response_model.dart';
import 'package:flutter/foundation.dart';

/// Satu baris absensi murid (GET /api/attendances)
class AttendanceModel {
  const AttendanceModel({
    required this.id,
    required this.studentId,
    required this.studentName,
    required this.className,
    required this.checkedInAt,
    this.checkedOutAt,
    required this.status,
  });

  final int id;
  final int studentId;
  final String studentName;
  final String className;
  final String checkedInAt; // HH:MM
  final String? checkedOutAt; // HH:MM, kosong kalau belum pulang
  final String status; // hadir | terlambat

  bool get isLate => status == 'terlambat';

  factory AttendanceModel.fromMap(Map<String, dynamic> json) {
    final id = json['id'];
    final student = json['student'];
    final inAt = json['checked_in_at'];
    final outAt = json['checked_out_at'];
    final status = json['status'];

    if (id is! int ||
        student is! Map ||
        inAt is! String ||
        status is! String ||
        (outAt != null && outAt is! String)) {
      throw const FormatException('Data absensi tidak lengkap');
    }

    final sid = student['id'];
    final sname = student['name'];
    final cls = student['class'];

    if (sid is! int || sname is! String) {
      throw const FormatException('Data murid pada absensi tidak lengkap');
    }

    return AttendanceModel(
      id: id,
      studentId: sid,
      studentName: sname,
      className: cls is String ? cls : '',
      checkedInAt: inAt,
      checkedOutAt: outAt as String?,
      status: status,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is AttendanceModel &&
      other.id == id &&
      other.studentId == studentId &&
      other.studentName == studentName &&
      other.className == className &&
      other.checkedInAt == checkedInAt &&
      other.checkedOutAt == checkedOutAt &&
      other.status == status;

  @override
  int get hashCode => Object.hash(
        id,
        studentId,
        studentName,
        className,
        checkedInAt,
        checkedOutAt,
        status,
      );
}

/// Satu baris absensi guru (GET /api/teacher-attendances). Tanpa status terlambat.
class TeacherAttendanceModel {
  const TeacherAttendanceModel({
    required this.id,
    required this.teacherId,
    required this.teacherName,
    required this.checkedInAt,
    this.checkedOutAt,
  });

  final int id;
  final int teacherId;
  final String teacherName;
  final String checkedInAt; // HH:MM
  final String? checkedOutAt; // HH:MM

  factory TeacherAttendanceModel.fromMap(Map<String, dynamic> json) {
    final id = json['id'];
    final teacher = json['teacher'];
    final inAt = json['checked_in_at'];
    final outAt = json['checked_out_at'];

    if (id is! int ||
        teacher is! Map ||
        inAt is! String ||
        (outAt != null && outAt is! String)) {
      throw const FormatException('Data absensi guru tidak lengkap');
    }

    final tid = teacher['id'];
    final tname = teacher['name'];

    if (tid is! int || tname is! String) {
      throw const FormatException('Data guru pada absensi tidak lengkap');
    }

    return TeacherAttendanceModel(
      id: id,
      teacherId: tid,
      teacherName: tname,
      checkedInAt: inAt,
      checkedOutAt: outAt as String?,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is TeacherAttendanceModel &&
      other.id == id &&
      other.teacherId == teacherId &&
      other.teacherName == teacherName &&
      other.checkedInAt == checkedInAt &&
      other.checkedOutAt == checkedOutAt;

  @override
  int get hashCode =>
      Object.hash(id, teacherId, teacherName, checkedInAt, checkedOutAt);
}

/// Jawaban GET /api/attendances
class AttendanceListResponseModel {
  const AttendanceListResponseModel({
    required this.success,
    required this.date,
    required this.data,
  });

  final bool success;
  final String date;
  final List<AttendanceModel> data;

  factory AttendanceListResponseModel.fromJson(String str) =>
      AttendanceListResponseModel.fromMap(jsonDecode(str));

  factory AttendanceListResponseModel.fromMap(Map<String, dynamic> json) {
    final date = json['date'];
    final list = json['data'];

    if (date is! String || list is! List) {
      throw const FormatException('Daftar absensi tidak lengkap');
    }

    return AttendanceListResponseModel(
      success: json['success'] == true,
      date: date,
      data: list
          .map((e) =>
              AttendanceModel.fromMap(Map<String, dynamic>.from(e as Map)))
          .toList(),
    );
  }
}

/// Jawaban GET /api/teacher-attendances
class TeacherAttendanceListResponseModel {
  const TeacherAttendanceListResponseModel({
    required this.success,
    required this.date,
    required this.data,
  });

  final bool success;
  final String date;
  final List<TeacherAttendanceModel> data;

  factory TeacherAttendanceListResponseModel.fromJson(String str) =>
      TeacherAttendanceListResponseModel.fromMap(jsonDecode(str));

  factory TeacherAttendanceListResponseModel.fromMap(
    Map<String, dynamic> json,
  ) {
    final date = json['date'];
    final list = json['data'];

    if (date is! String || list is! List) {
      throw const FormatException('Daftar absensi guru tidak lengkap');
    }

    return TeacherAttendanceListResponseModel(
      success: json['success'] == true,
      date: date,
      data: list
          .map(
            (e) => TeacherAttendanceModel.fromMap(
              Map<String, dynamic>.from(e as Map),
            ),
          )
          .toList(),
    );
  }
}

/// Gabungan data satu tanggal yang ditampilkan di layar Kehadiran
class AttendanceBoard {
  const AttendanceBoard({
    required this.date,
    required this.students,
    required this.teachers,
    required this.notYet,
  });

  final String date; // YYYY-MM-DD
  final List<AttendanceModel> students; // murid yang sudah tap
  final List<TeacherAttendanceModel> teachers; // guru yang sudah tap
  final List<StudentModel> notYet; // murid aktif yang belum tap

  int get lateCount => students.where((a) => a.isLate).length;
  int get onTimeCount => students.length - lateCount;
  int get checkedOutCount =>
      students.where((a) => a.checkedOutAt != null).length;
  int get teachersOutCount =>
      teachers.where((t) => t.checkedOutAt != null).length;

  @override
  bool operator ==(Object other) =>
      other is AttendanceBoard &&
      other.date == date &&
      listEquals(other.students, students) &&
      listEquals(other.teachers, teachers) &&
      listEquals(other.notYet, notYet);

  @override
  int get hashCode => Object.hash(
        date,
        Object.hashAll(students),
        Object.hashAll(teachers),
        Object.hashAll(notYet),
      );
}
