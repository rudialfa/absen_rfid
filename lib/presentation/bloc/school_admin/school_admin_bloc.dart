import 'package:absensi/data/datasources/school_remote_datasource.dart';
import 'package:absensi/data/model/request/school/school_request_model.dart';
import 'package:absensi/data/model/response/school/school_response_model.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'school_admin_event.dart';
part 'school_admin_state.dart';
part 'school_admin_bloc.freezed.dart';

class SchoolAdminBloc extends Bloc<SchoolAdminEvent, SchoolAdminState> {
  final SchoolRemoteDatasource remoteDatasource;

  /// Penanda permintaan daftar terakhir, jawaban yang lebih lama diabaikan
  int _listSeq = 0;

  SchoolAdminBloc(this.remoteDatasource) : super(const _Initial()) {
    on<_GetList>(_onGetList);
    on<_Create>(_onCreate);
    on<_ResetPassword>(_onResetPassword);
  }

  bool get _busy => state.maybeWhen(saving: () => true, orElse: () => false);

  Future<void> _onGetList(
    _GetList event,
    Emitter<SchoolAdminState> emit,
  ) async {
    final seq = ++_listSeq;
    emit(const SchoolAdminState.listLoading());

    final res = await remoteDatasource.admins(event.schoolId);
    if (seq != _listSeq) return;

    res.fold(
      (l) => emit(SchoolAdminState.listFailed(l)),
      (r) => emit(SchoolAdminState.listLoaded(r.data)),
    );
  }

  Future<void> _onCreate(
    _Create event,
    Emitter<SchoolAdminState> emit,
  ) async {
    if (_busy) return; // cegah dobel tekan

    emit(const SchoolAdminState.saving());

    final res =
        await remoteDatasource.createAdmin(event.schoolId, event.request);
    res.fold(
      (l) => emit(SchoolAdminState.saveFailed(l)),
      (r) => emit(
        SchoolAdminState.passwordIssued(r.admin.email, r.password, true),
      ),
    );
  }

  Future<void> _onResetPassword(
    _ResetPassword event,
    Emitter<SchoolAdminState> emit,
  ) async {
    if (_busy) return;

    emit(const SchoolAdminState.saving());

    final res = await remoteDatasource.resetAdminPassword(event.adminId);
    res.fold(
      (l) => emit(SchoolAdminState.saveFailed(l)),
      (r) => emit(
        SchoolAdminState.passwordIssued(event.email, r.password, false),
      ),
    );
  }
}
