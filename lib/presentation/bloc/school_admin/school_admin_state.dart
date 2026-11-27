part of 'school_admin_bloc.dart';

@freezed
class SchoolAdminState with _$SchoolAdminState {
  const factory SchoolAdminState.initial() = _Initial;
  const factory SchoolAdminState.listLoading() = _ListLoading;
  const factory SchoolAdminState.listLoaded(List<SchoolAdminModel> items) =
      _ListLoaded;
  const factory SchoolAdminState.listFailed(String message) = _ListFailed;

  const factory SchoolAdminState.saving() = _Saving;
  const factory SchoolAdminState.saveFailed(String message) = _SaveFailed;

  /// Password baru admin: akun baru ([isNew] true) atau hasil reset.
  /// Hanya ada di state ini dan tidak disimpan di tempat lain.
  const factory SchoolAdminState.passwordIssued(
    String email,
    String password,
    bool isNew,
  ) = _PasswordIssued;
}
