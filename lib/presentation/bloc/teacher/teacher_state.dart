part of 'teacher_bloc.dart';

@freezed
class TeacherState with _$TeacherState {
  const factory TeacherState.initial() = _Initial;
  const factory TeacherState.listLoading() = _ListLoading;
  const factory TeacherState.listLoaded(List<TeacherModel> items) = _ListLoaded;
  const factory TeacherState.listFailed(String message) = _ListFailed;

  const factory TeacherState.saving() = _Saving;
  const factory TeacherState.saved(String message) = _Saved;
  const factory TeacherState.saveFailed(String message) = _SaveFailed;

  /// Password baru untuk guru: akun baru ([isNew] true) atau hasil reset.
  /// Hanya ada di state ini dan tidak disimpan di tempat lain.
  /// [hasToken] false = kartu belum bertoken (kartu lama).
  const factory TeacherState.passwordIssued(
    String email,
    String password,
    bool isNew, {
    @Default(true) bool hasToken,
  }) = _PasswordIssued;
}
