part of 'attendance_bloc.dart';

@freezed
abstract class AttendanceEvent with _$AttendanceEvent {
  /// [date] berformat YYYY-MM-DD. [silent] untuk pembaruan otomatis.
  const factory AttendanceEvent.load(
    String date, {
    @Default(false) bool silent,
  }) = _Load;
}
