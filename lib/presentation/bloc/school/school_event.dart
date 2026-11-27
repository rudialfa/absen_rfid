part of 'school_bloc.dart';

@freezed
class SchoolEvent with _$SchoolEvent {
  const factory SchoolEvent.getList() = _GetList;
  const factory SchoolEvent.create(SchoolCreateRequestModel request) = _Create;
  const factory SchoolEvent.update(int id, SchoolUpdateRequestModel request) =
      _Update;
  const factory SchoolEvent.rotateKey(int id) = _RotateKey;
  const factory SchoolEvent.setKey(int id, CardKeyRequestModel request) =
      _SetKey;
}
