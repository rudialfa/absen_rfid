import 'package:absensi/data/datasources/api_helper.dart';
import 'package:absensi/data/model/request/teacher/teacher_request_model.dart';
import 'package:absensi/data/model/response/account/password_response_model.dart';
import 'package:absensi/data/model/response/teacher/teacher_response_model.dart';
import 'package:dartz/dartz.dart';

class TeacherRemoteDatasource {
  TeacherRemoteDatasource({ApiHelper? api}) : api = api ?? ApiHelper();

  final ApiHelper api;

  // GET /api/teachers (khusus admin sekolah)
  Future<Either<String, TeacherListResponseModel>> list() async {
    final res = await api.send('GET', '/teachers');
    return ApiHelper.handle(res, TeacherListResponseModel.fromJson);
  }

  // POST /api/teachers: akun guru dibuat, password acak tampil sekali
  Future<Either<String, TeacherActionResponseModel>> create(
    TeacherCreateRequestModel request,
  ) async {
    final res = await api.send('POST', '/teachers', body: request.toJson());

    return ApiHelper.handle(
      res,
      TeacherActionResponseModel.fromJson,
      ok: const {200, 201},
    ).flatMap(
      (m) => m.password == null
          ? Left<String, TeacherActionResponseModel>(ApiHelper.badResponse)
          : Right<String, TeacherActionResponseModel>(m),
    );
  }

  // PUT /api/teachers/{id}
  Future<Either<String, TeacherActionResponseModel>> update(
    int id,
    TeacherUpdateRequestModel request,
  ) async {
    final res = await api.send('PUT', '/teachers/$id', body: request.toJson());
    return ApiHelper.handle(res, TeacherActionResponseModel.fromJson);
  }

  // POST /api/teachers/{id}/replace-card: memakai hasil scan terakhir di server
  Future<Either<String, TeacherActionResponseModel>> replaceCard(int id) async {
    final res = await api.send('POST', '/teachers/$id/replace-card');
    return ApiHelper.handle(res, TeacherActionResponseModel.fromJson);
  }

  // POST /api/users/{userId}/reset-password (guru atau wali)
  Future<Either<String, PasswordResponseModel>> resetPassword(
      int userId) async {
    final res = await api.send('POST', '/users/$userId/reset-password');
    return ApiHelper.handle(res, PasswordResponseModel.fromJson);
  }
}
