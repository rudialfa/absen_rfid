import 'package:absensi/data/datasources/api_helper.dart';
import 'package:absensi/data/model/response/attendance/attendance_response_model.dart';
import 'package:dartz/dartz.dart';

class AttendanceRemoteDatasource {
  AttendanceRemoteDatasource({ApiHelper? api}) : api = api ?? ApiHelper();

  final ApiHelper api;

  // GET /api/attendances?date=YYYY-MM-DD (admin: semua murid)
  Future<Either<String, AttendanceListResponseModel>> students(
    String date,
  ) async {
    final res = await api.send('GET', '/attendances', query: {'date': date});
    return ApiHelper.handle(res, AttendanceListResponseModel.fromJson);
  }

  // GET /api/teacher-attendances?date=YYYY-MM-DD (khusus admin)
  Future<Either<String, TeacherAttendanceListResponseModel>> teachers(
    String date,
  ) async {
    final res = await api.send(
      'GET',
      '/teacher-attendances',
      query: {'date': date},
    );
    return ApiHelper.handle(res, TeacherAttendanceListResponseModel.fromJson);
  }
}
