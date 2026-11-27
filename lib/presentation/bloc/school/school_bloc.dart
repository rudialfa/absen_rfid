import 'package:absensi/data/datasources/school_remote_datasource.dart';
import 'package:absensi/data/model/request/school/school_request_model.dart';
import 'package:absensi/data/model/response/school/school_response_model.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'school_event.dart';
part 'school_state.dart';
part 'school_bloc.freezed.dart';

class SchoolBloc extends Bloc<SchoolEvent, SchoolState> {
  final SchoolRemoteDatasource remoteDatasource;

  /// Penanda permintaan daftar terakhir, jawaban yang lebih lama diabaikan
  int _listSeq = 0;

  SchoolBloc(this.remoteDatasource) : super(const _Initial()) {
    on<_GetList>(_onGetList);
    on<_Create>(_onCreate);
    on<_Update>(_onUpdate);
    on<_RotateKey>(_onRotateKey);
    on<_SetKey>(_onSetKey);
  }

  bool get _busy => state.maybeWhen(saving: () => true, orElse: () => false);

  Future<void> _onGetList(
    _GetList event,
    Emitter<SchoolState> emit,
  ) async {
    final seq = ++_listSeq;
    emit(const SchoolState.listLoading());

    final res = await remoteDatasource.list();
    if (seq != _listSeq) return;

    res.fold(
      (l) => emit(SchoolState.listFailed(l)),
      (r) => emit(SchoolState.listLoaded(r.data)),
    );
  }

  Future<void> _onCreate(
    _Create event,
    Emitter<SchoolState> emit,
  ) async {
    if (_busy) return; // cegah dobel tekan

    emit(const SchoolState.saving());

    final res = await remoteDatasource.create(event.request);
    res.fold(
      (l) => emit(SchoolState.saveFailed(l)),
      (r) => emit(SchoolState.created(r.school, r.adminEmail, r.adminPassword)),
    );
  }

  Future<void> _onUpdate(
    _Update event,
    Emitter<SchoolState> emit,
  ) async {
    if (_busy) return;

    emit(const SchoolState.saving());

    final res = await remoteDatasource.update(event.id, event.request);
    res.fold(
      (l) => emit(SchoolState.saveFailed(l)),
      (r) => emit(SchoolState.saved('Sekolah diperbarui', r.data)),
    );
  }

  Future<void> _onRotateKey(
    _RotateKey event,
    Emitter<SchoolState> emit,
  ) async {
    if (_busy) return;

    emit(const SchoolState.saving());

    final res = await remoteDatasource.rotateCardKey(event.id);
    res.fold(
      (l) => emit(SchoolState.saveFailed(l)),
      (r) => emit(
        SchoolState.saved(
          'Kunci kartu diputar. Kartu lama harus didaftarkan ulang.',
          r.data,
        ),
      ),
    );
  }

  Future<void> _onSetKey(
    _SetKey event,
    Emitter<SchoolState> emit,
  ) async {
    if (_busy) return;

    emit(const SchoolState.saving());

    final res = await remoteDatasource.setCardKey(event.id, event.request);
    res.fold(
      (l) => emit(SchoolState.saveFailed(l)),
      (r) => emit(SchoolState.saved('Kunci kartu disimpan', r.data)),
    );
  }
}
