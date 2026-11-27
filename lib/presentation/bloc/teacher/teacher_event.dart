part of 'teacher_bloc.dart';

@freezed
class TeacherEvent with _$TeacherEvent {
  const factory TeacherEvent.getList() = _GetList;
  const factory TeacherEvent.create(TeacherCreateRequestModel request) =
      _Create;
  const factory TeacherEvent.update(int id, TeacherUpdateRequestModel request) =
      _Update;
  const factory TeacherEvent.replaceCard(int id) = _ReplaceCard;

  /// [email] hanya untuk ditampilkan di dialog password
  const factory TeacherEvent.resetPassword(int userId, String email) =
      _ResetPassword;
}
