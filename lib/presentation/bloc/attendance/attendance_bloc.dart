import 'package:absensi/data/datasources/attendance_remote_datasource.dart';
import 'package:absensi/data/datasources/student_remote_datasource.dart';
import 'package:absensi/data/model/response/attendance/attendance_response_model.dart';
import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'attendance_event.dart';
part 'attendance_state.dart';
part 'attendance_bloc.freezed.dart';

class AttendanceBloc extends Bloc<AttendanceEvent, AttendanceState> {
  final AttendanceRemoteDatasource attendanceDatasource;
  final StudentRemoteDatasource studentDatasource;

  /// Penanda permintaan terakhir, jawaban yang lebih lama diabaikan
  int _seq = 0;

  AttendanceBloc(this.attendanceDatasource, this.studentDatasource)
      : super(const _Initial()) {
    on<_Load>(_onLoad);
  }

  static String? _failure(Either<String, Object?> e) =>
      e.fold((l) => l, (_) => null);

  static T _value<T>(Either<String, T> e) =>
      e.fold<T>((_) => throw StateError('tidak mungkin'), (r) => r);

  Future<void> _onLoad(
    _Load event,
    Emitter<AttendanceState> emit,
  ) async {
    final seq = ++_seq;

    // Pembaruan otomatis (silent) tidak mengganti tampilan dengan loading, dan
    // kalau gagal, data yang sudah tampil dipertahankan.
    final hasBoard = state.maybeWhen(loaded: (_) => true, orElse: () => false);
    final quiet = event.silent && hasBoard;

    if (!quiet) emit(const AttendanceState.loading());

    // Tiga permintaan berjalan bersamaan
    final fa = attendanceDatasource.students(event.date);
    final ft = attendanceDatasource.teachers(event.date);
    final fs = studentDatasource.list(active: true);

    final a = await fa;
    final t = await ft;
    final s = await fs;
    if (seq != _seq) return;

    final failure = _failure(a) ?? _failure(t) ?? _failure(s);
    if (failure != null) {
      if (!quiet) emit(AttendanceState.failed(failure));
      return;
    }

    final present = _value(a).data;
    final presentIds = present.map((x) => x.studentId).toSet();
    final notYet =
        _value(s).data.where((x) => !presentIds.contains(x.id)).toList();

    emit(
      AttendanceState.loaded(
        AttendanceBoard(
          date: event.date,
          students: present,
          teachers: _value(t).data,
          notYet: notYet,
        ),
      ),
    );
  }
}
