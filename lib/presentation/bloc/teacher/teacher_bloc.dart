import 'package:absensi/data/datasources/teacher_remote_datasource.dart';
import 'package:absensi/data/model/request/teacher/teacher_request_model.dart';
import 'package:absensi/data/model/response/teacher/teacher_response_model.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'teacher_event.dart';
part 'teacher_state.dart';
part 'teacher_bloc.freezed.dart';

class TeacherBloc extends Bloc<TeacherEvent, TeacherState> {
  final TeacherRemoteDatasource remoteDatasource;

  /// Penanda permintaan daftar terakhir, jawaban yang lebih lama diabaikan
  int _listSeq = 0;

  TeacherBloc(this.remoteDatasource) : super(const _Initial()) {
    on<_GetList>(_onGetList);
    on<_Create>(_onCreate);
    on<_Update>(_onUpdate);
    on<_ReplaceCard>(_onReplaceCard);
    on<_ResetPassword>(_onResetPassword);
  }

  bool get _busy => state.maybeWhen(saving: () => true, orElse: () => false);

  Future<void> _onGetList(
    _GetList event,
    Emitter<TeacherState> emit,
  ) async {
    final seq = ++_listSeq;
    emit(const TeacherState.listLoading());

    final res = await remoteDatasource.list();
    if (seq != _listSeq) return;

    res.fold(
      (l) => emit(TeacherState.listFailed(l)),
      (r) => emit(TeacherState.listLoaded(r.data)),
    );
  }

  Future<void> _onCreate(
    _Create event,
    Emitter<TeacherState> emit,
  ) async {
    if (_busy) return; // cegah dobel tekan

    emit(const TeacherState.saving());

    final res = await remoteDatasource.create(event.request);
    res.fold(
      (l) => emit(TeacherState.saveFailed(l)),
      // Password dijamin ada oleh datasource (jawaban tanpa password dianggap rusak)
      (r) => emit(
        TeacherState.passwordIssued(
          r.data.email,
          r.password!,
          true,
          hasToken: r.data.hasToken,
        ),
      ),
    );
  }

  Future<void> _onUpdate(
    _Update event,
    Emitter<TeacherState> emit,
  ) async {
    if (_busy) return;

    emit(const TeacherState.saving());

    final res = await remoteDatasource.update(event.id, event.request);
    res.fold(
      (l) => emit(TeacherState.saveFailed(l)),
      (r) => emit(const TeacherState.saved('Data guru diperbarui')),
    );
  }

  Future<void> _onReplaceCard(
    _ReplaceCard event,
    Emitter<TeacherState> emit,
  ) async {
    if (_busy) return;

    emit(const TeacherState.saving());

    final res = await remoteDatasource.replaceCard(event.id);
    res.fold(
      (l) => emit(TeacherState.saveFailed(l)),
      (r) => emit(
        TeacherState.saved(
          r.data.hasToken
              ? 'Kartu guru diganti'
              : 'Kartu guru diganti. Kartu belum bertoken (kartu lama).',
        ),
      ),
    );
  }

  Future<void> _onResetPassword(
    _ResetPassword event,
    Emitter<TeacherState> emit,
  ) async {
    if (_busy) return;

    emit(const TeacherState.saving());

    final res = await remoteDatasource.resetPassword(event.userId);
    res.fold(
      (l) => emit(TeacherState.saveFailed(l)),
      (r) => emit(TeacherState.passwordIssued(event.email, r.password, false)),
    );
  }
}
