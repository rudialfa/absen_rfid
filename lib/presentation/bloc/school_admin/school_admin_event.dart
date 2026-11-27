part of 'school_admin_bloc.dart';

@freezed
class SchoolAdminEvent with _$SchoolAdminEvent {
  const factory SchoolAdminEvent.getList(int schoolId) = _GetList;
  const factory SchoolAdminEvent.create(
    int schoolId,
    SchoolAdminRequestModel request,
  ) = _Create;

  /// [email] hanya untuk ditampilkan di dialog password
  const factory SchoolAdminEvent.resetPassword(int adminId, String email) =
      _ResetPassword;
}
