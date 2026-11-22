part of 'attendance_bloc.dart';

@freezed
class AttendanceState with _$AttendanceState {
  const factory AttendanceState.initial() = _Initial;
  const factory AttendanceState.loading() = _Loading;
  const factory AttendanceState.loaded(AttendanceBoard board) = _Loaded;
  const factory AttendanceState.failed(String message) = _Failed;
}
