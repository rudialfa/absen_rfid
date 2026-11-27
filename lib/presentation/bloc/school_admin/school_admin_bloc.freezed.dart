// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'school_admin_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SchoolAdminEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is SchoolAdminEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'SchoolAdminEvent()';
  }
}

/// @nodoc
class $SchoolAdminEventCopyWith<$Res> {
  $SchoolAdminEventCopyWith(
      SchoolAdminEvent _, $Res Function(SchoolAdminEvent) __);
}

/// Adds pattern-matching-related methods to [SchoolAdminEvent].
extension SchoolAdminEventPatterns on SchoolAdminEvent {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_GetList value)? getList,
    TResult Function(_Create value)? create,
    TResult Function(_ResetPassword value)? resetPassword,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _GetList() when getList != null:
        return getList(_that);
      case _Create() when create != null:
        return create(_that);
      case _ResetPassword() when resetPassword != null:
        return resetPassword(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_GetList value) getList,
    required TResult Function(_Create value) create,
    required TResult Function(_ResetPassword value) resetPassword,
  }) {
    final _that = this;
    switch (_that) {
      case _GetList():
        return getList(_that);
      case _Create():
        return create(_that);
      case _ResetPassword():
        return resetPassword(_that);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_GetList value)? getList,
    TResult? Function(_Create value)? create,
    TResult? Function(_ResetPassword value)? resetPassword,
  }) {
    final _that = this;
    switch (_that) {
      case _GetList() when getList != null:
        return getList(_that);
      case _Create() when create != null:
        return create(_that);
      case _ResetPassword() when resetPassword != null:
        return resetPassword(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int schoolId)? getList,
    TResult Function(int schoolId, SchoolAdminRequestModel request)? create,
    TResult Function(int adminId, String email)? resetPassword,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _GetList() when getList != null:
        return getList(_that.schoolId);
      case _Create() when create != null:
        return create(_that.schoolId, _that.request);
      case _ResetPassword() when resetPassword != null:
        return resetPassword(_that.adminId, _that.email);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int schoolId) getList,
    required TResult Function(int schoolId, SchoolAdminRequestModel request)
        create,
    required TResult Function(int adminId, String email) resetPassword,
  }) {
    final _that = this;
    switch (_that) {
      case _GetList():
        return getList(_that.schoolId);
      case _Create():
        return create(_that.schoolId, _that.request);
      case _ResetPassword():
        return resetPassword(_that.adminId, _that.email);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int schoolId)? getList,
    TResult? Function(int schoolId, SchoolAdminRequestModel request)? create,
    TResult? Function(int adminId, String email)? resetPassword,
  }) {
    final _that = this;
    switch (_that) {
      case _GetList() when getList != null:
        return getList(_that.schoolId);
      case _Create() when create != null:
        return create(_that.schoolId, _that.request);
      case _ResetPassword() when resetPassword != null:
        return resetPassword(_that.adminId, _that.email);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _GetList implements SchoolAdminEvent {
  const _GetList(this.schoolId);

  final int schoolId;

  /// Create a copy of SchoolAdminEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$GetListCopyWith<_GetList> get copyWith =>
      __$GetListCopyWithImpl<_GetList>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _GetList &&
            (identical(other.schoolId, schoolId) ||
                other.schoolId == schoolId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, schoolId);

  @override
  String toString() {
    return 'SchoolAdminEvent.getList(schoolId: $schoolId)';
  }
}

/// @nodoc
abstract mixin class _$GetListCopyWith<$Res>
    implements $SchoolAdminEventCopyWith<$Res> {
  factory _$GetListCopyWith(_GetList value, $Res Function(_GetList) _then) =
      __$GetListCopyWithImpl;
  @useResult
  $Res call({int schoolId});
}

/// @nodoc
class __$GetListCopyWithImpl<$Res> implements _$GetListCopyWith<$Res> {
  __$GetListCopyWithImpl(this._self, this._then);

  final _GetList _self;
  final $Res Function(_GetList) _then;

  /// Create a copy of SchoolAdminEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? schoolId = null,
  }) {
    return _then(_GetList(
      null == schoolId
          ? _self.schoolId
          : schoolId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _Create implements SchoolAdminEvent {
  const _Create(this.schoolId, this.request);

  final int schoolId;
  final SchoolAdminRequestModel request;

  /// Create a copy of SchoolAdminEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CreateCopyWith<_Create> get copyWith =>
      __$CreateCopyWithImpl<_Create>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Create &&
            (identical(other.schoolId, schoolId) ||
                other.schoolId == schoolId) &&
            (identical(other.request, request) || other.request == request));
  }

  @override
  int get hashCode => Object.hash(runtimeType, schoolId, request);

  @override
  String toString() {
    return 'SchoolAdminEvent.create(schoolId: $schoolId, request: $request)';
  }
}

/// @nodoc
abstract mixin class _$CreateCopyWith<$Res>
    implements $SchoolAdminEventCopyWith<$Res> {
  factory _$CreateCopyWith(_Create value, $Res Function(_Create) _then) =
      __$CreateCopyWithImpl;
  @useResult
  $Res call({int schoolId, SchoolAdminRequestModel request});
}

/// @nodoc
class __$CreateCopyWithImpl<$Res> implements _$CreateCopyWith<$Res> {
  __$CreateCopyWithImpl(this._self, this._then);

  final _Create _self;
  final $Res Function(_Create) _then;

  /// Create a copy of SchoolAdminEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? schoolId = null,
    Object? request = null,
  }) {
    return _then(_Create(
      null == schoolId
          ? _self.schoolId
          : schoolId // ignore: cast_nullable_to_non_nullable
              as int,
      null == request
          ? _self.request
          : request // ignore: cast_nullable_to_non_nullable
              as SchoolAdminRequestModel,
    ));
  }
}

/// @nodoc

class _ResetPassword implements SchoolAdminEvent {
  const _ResetPassword(this.adminId, this.email);

  final int adminId;
  final String email;

  /// Create a copy of SchoolAdminEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ResetPasswordCopyWith<_ResetPassword> get copyWith =>
      __$ResetPasswordCopyWithImpl<_ResetPassword>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ResetPassword &&
            (identical(other.adminId, adminId) || other.adminId == adminId) &&
            (identical(other.email, email) || other.email == email));
  }

  @override
  int get hashCode => Object.hash(runtimeType, adminId, email);

  @override
  String toString() {
    return 'SchoolAdminEvent.resetPassword(adminId: $adminId, email: $email)';
  }
}

/// @nodoc
abstract mixin class _$ResetPasswordCopyWith<$Res>
    implements $SchoolAdminEventCopyWith<$Res> {
  factory _$ResetPasswordCopyWith(
          _ResetPassword value, $Res Function(_ResetPassword) _then) =
      __$ResetPasswordCopyWithImpl;
  @useResult
  $Res call({int adminId, String email});
}

/// @nodoc
class __$ResetPasswordCopyWithImpl<$Res>
    implements _$ResetPasswordCopyWith<$Res> {
  __$ResetPasswordCopyWithImpl(this._self, this._then);

  final _ResetPassword _self;
  final $Res Function(_ResetPassword) _then;

  /// Create a copy of SchoolAdminEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? adminId = null,
    Object? email = null,
  }) {
    return _then(_ResetPassword(
      null == adminId
          ? _self.adminId
          : adminId // ignore: cast_nullable_to_non_nullable
              as int,
      null == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
mixin _$SchoolAdminState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is SchoolAdminState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'SchoolAdminState()';
  }
}

/// @nodoc
class $SchoolAdminStateCopyWith<$Res> {
  $SchoolAdminStateCopyWith(
      SchoolAdminState _, $Res Function(SchoolAdminState) __);
}

/// Adds pattern-matching-related methods to [SchoolAdminState].
extension SchoolAdminStatePatterns on SchoolAdminState {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_ListLoading value)? listLoading,
    TResult Function(_ListLoaded value)? listLoaded,
    TResult Function(_ListFailed value)? listFailed,
    TResult Function(_Saving value)? saving,
    TResult Function(_SaveFailed value)? saveFailed,
    TResult Function(_PasswordIssued value)? passwordIssued,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Initial() when initial != null:
        return initial(_that);
      case _ListLoading() when listLoading != null:
        return listLoading(_that);
      case _ListLoaded() when listLoaded != null:
        return listLoaded(_that);
      case _ListFailed() when listFailed != null:
        return listFailed(_that);
      case _Saving() when saving != null:
        return saving(_that);
      case _SaveFailed() when saveFailed != null:
        return saveFailed(_that);
      case _PasswordIssued() when passwordIssued != null:
        return passwordIssued(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_ListLoading value) listLoading,
    required TResult Function(_ListLoaded value) listLoaded,
    required TResult Function(_ListFailed value) listFailed,
    required TResult Function(_Saving value) saving,
    required TResult Function(_SaveFailed value) saveFailed,
    required TResult Function(_PasswordIssued value) passwordIssued,
  }) {
    final _that = this;
    switch (_that) {
      case _Initial():
        return initial(_that);
      case _ListLoading():
        return listLoading(_that);
      case _ListLoaded():
        return listLoaded(_that);
      case _ListFailed():
        return listFailed(_that);
      case _Saving():
        return saving(_that);
      case _SaveFailed():
        return saveFailed(_that);
      case _PasswordIssued():
        return passwordIssued(_that);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_ListLoading value)? listLoading,
    TResult? Function(_ListLoaded value)? listLoaded,
    TResult? Function(_ListFailed value)? listFailed,
    TResult? Function(_Saving value)? saving,
    TResult? Function(_SaveFailed value)? saveFailed,
    TResult? Function(_PasswordIssued value)? passwordIssued,
  }) {
    final _that = this;
    switch (_that) {
      case _Initial() when initial != null:
        return initial(_that);
      case _ListLoading() when listLoading != null:
        return listLoading(_that);
      case _ListLoaded() when listLoaded != null:
        return listLoaded(_that);
      case _ListFailed() when listFailed != null:
        return listFailed(_that);
      case _Saving() when saving != null:
        return saving(_that);
      case _SaveFailed() when saveFailed != null:
        return saveFailed(_that);
      case _PasswordIssued() when passwordIssued != null:
        return passwordIssued(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? listLoading,
    TResult Function(List<SchoolAdminModel> items)? listLoaded,
    TResult Function(String message)? listFailed,
    TResult Function()? saving,
    TResult Function(String message)? saveFailed,
    TResult Function(String email, String password, bool isNew)? passwordIssued,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Initial() when initial != null:
        return initial();
      case _ListLoading() when listLoading != null:
        return listLoading();
      case _ListLoaded() when listLoaded != null:
        return listLoaded(_that.items);
      case _ListFailed() when listFailed != null:
        return listFailed(_that.message);
      case _Saving() when saving != null:
        return saving();
      case _SaveFailed() when saveFailed != null:
        return saveFailed(_that.message);
      case _PasswordIssued() when passwordIssued != null:
        return passwordIssued(_that.email, _that.password, _that.isNew);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() listLoading,
    required TResult Function(List<SchoolAdminModel> items) listLoaded,
    required TResult Function(String message) listFailed,
    required TResult Function() saving,
    required TResult Function(String message) saveFailed,
    required TResult Function(String email, String password, bool isNew)
        passwordIssued,
  }) {
    final _that = this;
    switch (_that) {
      case _Initial():
        return initial();
      case _ListLoading():
        return listLoading();
      case _ListLoaded():
        return listLoaded(_that.items);
      case _ListFailed():
        return listFailed(_that.message);
      case _Saving():
        return saving();
      case _SaveFailed():
        return saveFailed(_that.message);
      case _PasswordIssued():
        return passwordIssued(_that.email, _that.password, _that.isNew);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? listLoading,
    TResult? Function(List<SchoolAdminModel> items)? listLoaded,
    TResult? Function(String message)? listFailed,
    TResult? Function()? saving,
    TResult? Function(String message)? saveFailed,
    TResult? Function(String email, String password, bool isNew)?
        passwordIssued,
  }) {
    final _that = this;
    switch (_that) {
      case _Initial() when initial != null:
        return initial();
      case _ListLoading() when listLoading != null:
        return listLoading();
      case _ListLoaded() when listLoaded != null:
        return listLoaded(_that.items);
      case _ListFailed() when listFailed != null:
        return listFailed(_that.message);
      case _Saving() when saving != null:
        return saving();
      case _SaveFailed() when saveFailed != null:
        return saveFailed(_that.message);
      case _PasswordIssued() when passwordIssued != null:
        return passwordIssued(_that.email, _that.password, _that.isNew);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _Initial implements SchoolAdminState {
  const _Initial();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _Initial);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'SchoolAdminState.initial()';
  }
}

/// @nodoc

class _ListLoading implements SchoolAdminState {
  const _ListLoading();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _ListLoading);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'SchoolAdminState.listLoading()';
  }
}

/// @nodoc

class _ListLoaded implements SchoolAdminState {
  const _ListLoaded(final List<SchoolAdminModel> items) : _items = items;

  final List<SchoolAdminModel> _items;
  List<SchoolAdminModel> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  /// Create a copy of SchoolAdminState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ListLoadedCopyWith<_ListLoaded> get copyWith =>
      __$ListLoadedCopyWithImpl<_ListLoaded>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ListLoaded &&
            const DeepCollectionEquality().equals(other._items, _items));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_items));

  @override
  String toString() {
    return 'SchoolAdminState.listLoaded(items: $items)';
  }
}

/// @nodoc
abstract mixin class _$ListLoadedCopyWith<$Res>
    implements $SchoolAdminStateCopyWith<$Res> {
  factory _$ListLoadedCopyWith(
          _ListLoaded value, $Res Function(_ListLoaded) _then) =
      __$ListLoadedCopyWithImpl;
  @useResult
  $Res call({List<SchoolAdminModel> items});
}

/// @nodoc
class __$ListLoadedCopyWithImpl<$Res> implements _$ListLoadedCopyWith<$Res> {
  __$ListLoadedCopyWithImpl(this._self, this._then);

  final _ListLoaded _self;
  final $Res Function(_ListLoaded) _then;

  /// Create a copy of SchoolAdminState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? items = null,
  }) {
    return _then(_ListLoaded(
      null == items
          ? _self._items
          : items // ignore: cast_nullable_to_non_nullable
              as List<SchoolAdminModel>,
    ));
  }
}

/// @nodoc

class _ListFailed implements SchoolAdminState {
  const _ListFailed(this.message);

  final String message;

  /// Create a copy of SchoolAdminState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ListFailedCopyWith<_ListFailed> get copyWith =>
      __$ListFailedCopyWithImpl<_ListFailed>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ListFailed &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'SchoolAdminState.listFailed(message: $message)';
  }
}

/// @nodoc
abstract mixin class _$ListFailedCopyWith<$Res>
    implements $SchoolAdminStateCopyWith<$Res> {
  factory _$ListFailedCopyWith(
          _ListFailed value, $Res Function(_ListFailed) _then) =
      __$ListFailedCopyWithImpl;
  @useResult
  $Res call({String message});
}

/// @nodoc
class __$ListFailedCopyWithImpl<$Res> implements _$ListFailedCopyWith<$Res> {
  __$ListFailedCopyWithImpl(this._self, this._then);

  final _ListFailed _self;
  final $Res Function(_ListFailed) _then;

  /// Create a copy of SchoolAdminState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
  }) {
    return _then(_ListFailed(
      null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _Saving implements SchoolAdminState {
  const _Saving();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _Saving);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'SchoolAdminState.saving()';
  }
}

/// @nodoc

class _SaveFailed implements SchoolAdminState {
  const _SaveFailed(this.message);

  final String message;

  /// Create a copy of SchoolAdminState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SaveFailedCopyWith<_SaveFailed> get copyWith =>
      __$SaveFailedCopyWithImpl<_SaveFailed>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SaveFailed &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'SchoolAdminState.saveFailed(message: $message)';
  }
}

/// @nodoc
abstract mixin class _$SaveFailedCopyWith<$Res>
    implements $SchoolAdminStateCopyWith<$Res> {
  factory _$SaveFailedCopyWith(
          _SaveFailed value, $Res Function(_SaveFailed) _then) =
      __$SaveFailedCopyWithImpl;
  @useResult
  $Res call({String message});
}

/// @nodoc
class __$SaveFailedCopyWithImpl<$Res> implements _$SaveFailedCopyWith<$Res> {
  __$SaveFailedCopyWithImpl(this._self, this._then);

  final _SaveFailed _self;
  final $Res Function(_SaveFailed) _then;

  /// Create a copy of SchoolAdminState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
  }) {
    return _then(_SaveFailed(
      null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _PasswordIssued implements SchoolAdminState {
  const _PasswordIssued(this.email, this.password, this.isNew);

  final String email;
  final String password;
  final bool isNew;

  /// Create a copy of SchoolAdminState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PasswordIssuedCopyWith<_PasswordIssued> get copyWith =>
      __$PasswordIssuedCopyWithImpl<_PasswordIssued>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PasswordIssued &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.password, password) ||
                other.password == password) &&
            (identical(other.isNew, isNew) || other.isNew == isNew));
  }

  @override
  int get hashCode => Object.hash(runtimeType, email, password, isNew);

  @override
  String toString() {
    return 'SchoolAdminState.passwordIssued(email: $email, password: $password, isNew: $isNew)';
  }
}

/// @nodoc
abstract mixin class _$PasswordIssuedCopyWith<$Res>
    implements $SchoolAdminStateCopyWith<$Res> {
  factory _$PasswordIssuedCopyWith(
          _PasswordIssued value, $Res Function(_PasswordIssued) _then) =
      __$PasswordIssuedCopyWithImpl;
  @useResult
  $Res call({String email, String password, bool isNew});
}

/// @nodoc
class __$PasswordIssuedCopyWithImpl<$Res>
    implements _$PasswordIssuedCopyWith<$Res> {
  __$PasswordIssuedCopyWithImpl(this._self, this._then);

  final _PasswordIssued _self;
  final $Res Function(_PasswordIssued) _then;

  /// Create a copy of SchoolAdminState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? email = null,
    Object? password = null,
    Object? isNew = null,
  }) {
    return _then(_PasswordIssued(
      null == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      null == password
          ? _self.password
          : password // ignore: cast_nullable_to_non_nullable
              as String,
      null == isNew
          ? _self.isNew
          : isNew // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

// dart format on
