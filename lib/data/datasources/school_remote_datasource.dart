import 'package:absensi/data/datasources/api_helper.dart';
import 'package:absensi/data/model/request/school/school_request_model.dart';
import 'package:absensi/data/model/response/account/password_response_model.dart';
import 'package:absensi/data/model/response/school/school_response_model.dart';
import 'package:dartz/dartz.dart';

/// Endpoint khusus super admin (/api/super/...)
class SchoolRemoteDatasource {
  SchoolRemoteDatasource({ApiHelper? api}) : api = api ?? ApiHelper();

  final ApiHelper api;

  // GET /api/super/schools
  Future<Either<String, SchoolListResponseModel>> list() async {
    final res = await api.send('GET', '/super/schools');
    return ApiHelper.handle(res, SchoolListResponseModel.fromJson);
  }

  // POST /api/super/schools: sekolah, admin pertama, setelan awal, dan kunci kartu
  Future<Either<String, SchoolCreatedResponseModel>> create(
    SchoolCreateRequestModel request,
  ) async {
    final res =
        await api.send('POST', '/super/schools', body: request.toJson());
    return ApiHelper.handle(
      res,
      SchoolCreatedResponseModel.fromJson,
      ok: const {200, 201},
    );
  }

  // PUT /api/super/schools/{id}
  Future<Either<String, SchoolActionResponseModel>> update(
    int id,
    SchoolUpdateRequestModel request,
  ) async {
    final res =
        await api.send('PUT', '/super/schools/$id', body: request.toJson());
    return ApiHelper.handle(res, SchoolActionResponseModel.fromJson);
  }

  // POST /api/super/schools/{id}/card-key/rotate
  Future<Either<String, SchoolActionResponseModel>> rotateCardKey(
      int id) async {
    final res = await api.send('POST', '/super/schools/$id/card-key/rotate');
    return ApiHelper.handle(res, SchoolActionResponseModel.fromJson);
  }

  // PUT /api/super/schools/{id}/card-key
  Future<Either<String, SchoolActionResponseModel>> setCardKey(
    int id,
    CardKeyRequestModel request,
  ) async {
    final res = await api.send(
      'PUT',
      '/super/schools/$id/card-key',
      body: request.toJson(),
    );
    return ApiHelper.handle(res, SchoolActionResponseModel.fromJson);
  }

  // GET /api/super/schools/{id}/admins
  Future<Either<String, SchoolAdminListResponseModel>> admins(
      int schoolId) async {
    final res = await api.send('GET', '/super/schools/$schoolId/admins');
    return ApiHelper.handle(res, SchoolAdminListResponseModel.fromJson);
  }

  // POST /api/super/schools/{id}/admins
  Future<Either<String, SchoolAdminCreatedResponseModel>> createAdmin(
    int schoolId,
    SchoolAdminRequestModel request,
  ) async {
    final res = await api.send(
      'POST',
      '/super/schools/$schoolId/admins',
      body: request.toJson(),
    );
    return ApiHelper.handle(
      res,
      SchoolAdminCreatedResponseModel.fromJson,
      ok: const {200, 201},
    );
  }

  // POST /api/super/admins/{id}/reset-password
  Future<Either<String, PasswordResponseModel>> resetAdminPassword(
      int adminId) async {
    final res = await api.send('POST', '/super/admins/$adminId/reset-password');
    return ApiHelper.handle(res, PasswordResponseModel.fromJson);
  }
}
