part of 'school_bloc.dart';

@freezed
class SchoolState with _$SchoolState {
  const factory SchoolState.initial() = _Initial;
  const factory SchoolState.listLoading() = _ListLoading;
  const factory SchoolState.listLoaded(List<SchoolModel> items) = _ListLoaded;
  const factory SchoolState.listFailed(String message) = _ListFailed;

  const factory SchoolState.saving() = _Saving;

  /// Perubahan tersimpan. [school] adalah data terbaru sekolah itu.
  const factory SchoolState.saved(String message, SchoolModel school) = _Saved;
  const factory SchoolState.saveFailed(String message) = _SaveFailed;

  /// Sekolah baru dibuat beserta admin pertamanya.
  /// Password hanya ada di state ini dan tidak disimpan di tempat lain.
  const factory SchoolState.created(
    SchoolModel school,
    String adminEmail,
    String adminPassword,
  ) = _Created;
}
