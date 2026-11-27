// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'school_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SchoolEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is SchoolEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'SchoolEvent()';
  }
}

/// @nodoc
class $SchoolEventCopyWith<$Res> {
  $SchoolEventCopyWith(SchoolEvent _, $Res Function(SchoolEvent) __);
}

/// Adds pattern-matching-related methods to [SchoolEvent].
extension SchoolEventPatterns on SchoolEvent {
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
    TResult Function(_Update value)? update,
    TResult Function(_RotateKey value)? rotateKey,
    TResult Function(_SetKey value)? setKey,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _GetList() when getList != null:
        return getList(_that);
      case _Create() when create != null:
        return create(_that);
      case _Update() when update != null:
        return update(_that);
      case _RotateKey() when rotateKey != null:
        return rotateKey(_that);
      case _SetKey() when setKey != null:
        return setKey(_that);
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
    required TResult Function(_Update value) update,
    required TResult Function(_RotateKey value) rotateKey,
    required TResult Function(_SetKey value) setKey,
  }) {
    final _that = this;
    switch (_that) {
      case _GetList():
        return getList(_that);
      case _Create():
        return create(_that);
      case _Update():
        return update(_that);
      case _RotateKey():
        return rotateKey(_that);
      case _SetKey():
        return setKey(_that);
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
    TResult? Function(_Update value)? update,
    TResult? Function(_RotateKey value)? rotateKey,
    TResult? Function(_SetKey value)? setKey,
  }) {
    final _that = this;
    switch (_that) {
      case _GetList() when getList != null:
        return getList(_that);
      case _Create() when create != null:
        return create(_that);
      case _Update() when update != null:
        return update(_that);
      case _RotateKey() when rotateKey != null:
        return rotateKey(_that);
      case _SetKey() when setKey != null:
        return setKey(_that);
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
    TResult Function()? getList,
    TResult Function(SchoolCreateRequestModel request)? create,
    TResult Function(int id, SchoolUpdateRequestModel request)? update,
    TResult Function(int id)? rotateKey,
    TResult Function(int id, CardKeyRequestModel request)? setKey,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _GetList() when getList != null:
        return getList();
      case _Create() when create != null:
        return create(_that.request);
      case _Update() when update != null:
        return update(_that.id, _that.request);
      case _RotateKey() when rotateKey != null:
        return rotateKey(_that.id);
      case _SetKey() when setKey != null:
        return setKey(_that.id, _that.request);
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
    required TResult Function() getList,
    required TResult Function(SchoolCreateRequestModel request) create,
    required TResult Function(int id, SchoolUpdateRequestModel request) update,
    required TResult Function(int id) rotateKey,
    required TResult Function(int id, CardKeyRequestModel request) setKey,
  }) {
    final _that = this;
    switch (_that) {
      case _GetList():
        return getList();
      case _Create():
        return create(_that.request);
      case _Update():
        return update(_that.id, _that.request);
      case _RotateKey():
        return rotateKey(_that.id);
      case _SetKey():
        return setKey(_that.id, _that.request);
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
    TResult? Function()? getList,
    TResult? Function(SchoolCreateRequestModel request)? create,
    TResult? Function(int id, SchoolUpdateRequestModel request)? update,
    TResult? Function(int id)? rotateKey,
    TResult? Function(int id, CardKeyRequestModel request)? setKey,
  }) {
    final _that = this;
    switch (_that) {
      case _GetList() when getList != null:
        return getList();
      case _Create() when create != null:
        return create(_that.request);
      case _Update() when update != null:
        return update(_that.id, _that.request);
      case _RotateKey() when rotateKey != null:
        return rotateKey(_that.id);
      case _SetKey() when setKey != null:
        return setKey(_that.id, _that.request);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _GetList implements SchoolEvent {
  const _GetList();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _GetList);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'SchoolEvent.getList()';
  }
}

/// @nodoc

class _Create implements SchoolEvent {
  const _Create(this.request);

  final SchoolCreateRequestModel request;

  /// Create a copy of SchoolEvent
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
            (identical(other.request, request) || other.request == request));
  }

  @override
  int get hashCode => Object.hash(runtimeType, request);

  @override
  String toString() {
    return 'SchoolEvent.create(request: $request)';
  }
}

/// @nodoc
abstract mixin class _$CreateCopyWith<$Res>
    implements $SchoolEventCopyWith<$Res> {
  factory _$CreateCopyWith(_Create value, $Res Function(_Create) _then) =
      __$CreateCopyWithImpl;
  @useResult
  $Res call({SchoolCreateRequestModel request});
}

/// @nodoc
class __$CreateCopyWithImpl<$Res> implements _$CreateCopyWith<$Res> {
  __$CreateCopyWithImpl(this._self, this._then);

  final _Create _self;
  final $Res Function(_Create) _then;

  /// Create a copy of SchoolEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? request = null,
  }) {
    return _then(_Create(
      null == request
          ? _self.request
          : request // ignore: cast_nullable_to_non_nullable
              as SchoolCreateRequestModel,
    ));
  }
}

/// @nodoc

class _Update implements SchoolEvent {
  const _Update(this.id, this.request);

  final int id;
  final SchoolUpdateRequestModel request;

  /// Create a copy of SchoolEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$UpdateCopyWith<_Update> get copyWith =>
      __$UpdateCopyWithImpl<_Update>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Update &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.request, request) || other.request == request));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, request);

  @override
  String toString() {
    return 'SchoolEvent.update(id: $id, request: $request)';
  }
}

/// @nodoc
abstract mixin class _$UpdateCopyWith<$Res>
    implements $SchoolEventCopyWith<$Res> {
  factory _$UpdateCopyWith(_Update value, $Res Function(_Update) _then) =
      __$UpdateCopyWithImpl;
  @useResult
  $Res call({int id, SchoolUpdateRequestModel request});
}

/// @nodoc
class __$UpdateCopyWithImpl<$Res> implements _$UpdateCopyWith<$Res> {
  __$UpdateCopyWithImpl(this._self, this._then);

  final _Update _self;
  final $Res Function(_Update) _then;

  /// Create a copy of SchoolEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? request = null,
  }) {
    return _then(_Update(
      null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      null == request
          ? _self.request
          : request // ignore: cast_nullable_to_non_nullable
              as SchoolUpdateRequestModel,
    ));
  }
}

/// @nodoc

class _RotateKey implements SchoolEvent {
  const _RotateKey(this.id);

  final int id;

  /// Create a copy of SchoolEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$RotateKeyCopyWith<_RotateKey> get copyWith =>
      __$RotateKeyCopyWithImpl<_RotateKey>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _RotateKey &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'SchoolEvent.rotateKey(id: $id)';
  }
}

/// @nodoc
abstract mixin class _$RotateKeyCopyWith<$Res>
    implements $SchoolEventCopyWith<$Res> {
  factory _$RotateKeyCopyWith(
          _RotateKey value, $Res Function(_RotateKey) _then) =
      __$RotateKeyCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class __$RotateKeyCopyWithImpl<$Res> implements _$RotateKeyCopyWith<$Res> {
  __$RotateKeyCopyWithImpl(this._self, this._then);

  final _RotateKey _self;
  final $Res Function(_RotateKey) _then;

  /// Create a copy of SchoolEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(_RotateKey(
      null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _SetKey implements SchoolEvent {
  const _SetKey(this.id, this.request);

  final int id;
  final CardKeyRequestModel request;

  /// Create a copy of SchoolEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SetKeyCopyWith<_SetKey> get copyWith =>
      __$SetKeyCopyWithImpl<_SetKey>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SetKey &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.request, request) || other.request == request));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, request);

  @override
  String toString() {
    return 'SchoolEvent.setKey(id: $id, request: $request)';
  }
}

/// @nodoc
abstract mixin class _$SetKeyCopyWith<$Res>
    implements $SchoolEventCopyWith<$Res> {
  factory _$SetKeyCopyWith(_SetKey value, $Res Function(_SetKey) _then) =
      __$SetKeyCopyWithImpl;
  @useResult
  $Res call({int id, CardKeyRequestModel request});
}

/// @nodoc
class __$SetKeyCopyWithImpl<$Res> implements _$SetKeyCopyWith<$Res> {
  __$SetKeyCopyWithImpl(this._self, this._then);

  final _SetKey _self;
  final $Res Function(_SetKey) _then;

  /// Create a copy of SchoolEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? request = null,
  }) {
    return _then(_SetKey(
      null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      null == request
          ? _self.request
          : request // ignore: cast_nullable_to_non_nullable
              as CardKeyRequestModel,
    ));
  }
}

/// @nodoc
mixin _$SchoolState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is SchoolState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'SchoolState()';
  }
}

/// @nodoc
class $SchoolStateCopyWith<$Res> {
  $SchoolStateCopyWith(SchoolState _, $Res Function(SchoolState) __);
}

/// Adds pattern-matching-related methods to [SchoolState].
extension SchoolStatePatterns on SchoolState {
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
    TResult Function(_Saved value)? saved,
    TResult Function(_SaveFailed value)? saveFailed,
    TResult Function(_Created value)? created,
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
      case _Saved() when saved != null:
        return saved(_that);
      case _SaveFailed() when saveFailed != null:
        return saveFailed(_that);
      case _Created() when created != null:
        return created(_that);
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
    required TResult Function(_Saved value) saved,
    required TResult Function(_SaveFailed value) saveFailed,
    required TResult Function(_Created value) created,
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
      case _Saved():
        return saved(_that);
      case _SaveFailed():
        return saveFailed(_that);
      case _Created():
        return created(_that);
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
    TResult? Function(_Saved value)? saved,
    TResult? Function(_SaveFailed value)? saveFailed,
    TResult? Function(_Created value)? created,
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
      case _Saved() when saved != null:
        return saved(_that);
      case _SaveFailed() when saveFailed != null:
        return saveFailed(_that);
      case _Created() when created != null:
        return created(_that);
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
    TResult Function(List<SchoolModel> items)? listLoaded,
    TResult Function(String message)? listFailed,
    TResult Function()? saving,
    TResult Function(String message, SchoolModel school)? saved,
    TResult Function(String message)? saveFailed,
    TResult Function(
            SchoolModel school, String adminEmail, String adminPassword)?
        created,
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
      case _Saved() when saved != null:
        return saved(_that.message, _that.school);
      case _SaveFailed() when saveFailed != null:
        return saveFailed(_that.message);
      case _Created() when created != null:
        return created(_that.school, _that.adminEmail, _that.adminPassword);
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
    required TResult Function(List<SchoolModel> items) listLoaded,
    required TResult Function(String message) listFailed,
    required TResult Function() saving,
    required TResult Function(String message, SchoolModel school) saved,
    required TResult Function(String message) saveFailed,
    required TResult Function(
            SchoolModel school, String adminEmail, String adminPassword)
        created,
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
      case _Saved():
        return saved(_that.message, _that.school);
      case _SaveFailed():
        return saveFailed(_that.message);
      case _Created():
        return created(_that.school, _that.adminEmail, _that.adminPassword);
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
    TResult? Function(List<SchoolModel> items)? listLoaded,
    TResult? Function(String message)? listFailed,
    TResult? Function()? saving,
    TResult? Function(String message, SchoolModel school)? saved,
    TResult? Function(String message)? saveFailed,
    TResult? Function(
            SchoolModel school, String adminEmail, String adminPassword)?
        created,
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
      case _Saved() when saved != null:
        return saved(_that.message, _that.school);
      case _SaveFailed() when saveFailed != null:
        return saveFailed(_that.message);
      case _Created() when created != null:
        return created(_that.school, _that.adminEmail, _that.adminPassword);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _Initial implements SchoolState {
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
    return 'SchoolState.initial()';
  }
}

/// @nodoc

class _ListLoading implements SchoolState {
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
    return 'SchoolState.listLoading()';
  }
}

/// @nodoc

class _ListLoaded implements SchoolState {
  const _ListLoaded(final List<SchoolModel> items) : _items = items;

  final List<SchoolModel> _items;
  List<SchoolModel> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  /// Create a copy of SchoolState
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
    return 'SchoolState.listLoaded(items: $items)';
  }
}

/// @nodoc
abstract mixin class _$ListLoadedCopyWith<$Res>
    implements $SchoolStateCopyWith<$Res> {
  factory _$ListLoadedCopyWith(
          _ListLoaded value, $Res Function(_ListLoaded) _then) =
      __$ListLoadedCopyWithImpl;
  @useResult
  $Res call({List<SchoolModel> items});
}

/// @nodoc
class __$ListLoadedCopyWithImpl<$Res> implements _$ListLoadedCopyWith<$Res> {
  __$ListLoadedCopyWithImpl(this._self, this._then);

  final _ListLoaded _self;
  final $Res Function(_ListLoaded) _then;

  /// Create a copy of SchoolState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? items = null,
  }) {
    return _then(_ListLoaded(
      null == items
          ? _self._items
          : items // ignore: cast_nullable_to_non_nullable
              as List<SchoolModel>,
    ));
  }
}

/// @nodoc

class _ListFailed implements SchoolState {
  const _ListFailed(this.message);

  final String message;

  /// Create a copy of SchoolState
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
    return 'SchoolState.listFailed(message: $message)';
  }
}

/// @nodoc
abstract mixin class _$ListFailedCopyWith<$Res>
    implements $SchoolStateCopyWith<$Res> {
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

  /// Create a copy of SchoolState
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

class _Saving implements SchoolState {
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
    return 'SchoolState.saving()';
  }
}

/// @nodoc

class _Saved implements SchoolState {
  const _Saved(this.message, this.school);

  final String message;
  final SchoolModel school;

  /// Create a copy of SchoolState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SavedCopyWith<_Saved> get copyWith =>
      __$SavedCopyWithImpl<_Saved>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Saved &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.school, school) || other.school == school));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message, school);

  @override
  String toString() {
    return 'SchoolState.saved(message: $message, school: $school)';
  }
}

/// @nodoc
abstract mixin class _$SavedCopyWith<$Res>
    implements $SchoolStateCopyWith<$Res> {
  factory _$SavedCopyWith(_Saved value, $Res Function(_Saved) _then) =
      __$SavedCopyWithImpl;
  @useResult
  $Res call({String message, SchoolModel school});
}

/// @nodoc
class __$SavedCopyWithImpl<$Res> implements _$SavedCopyWith<$Res> {
  __$SavedCopyWithImpl(this._self, this._then);

  final _Saved _self;
  final $Res Function(_Saved) _then;

  /// Create a copy of SchoolState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
    Object? school = null,
  }) {
    return _then(_Saved(
      null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      null == school
          ? _self.school
          : school // ignore: cast_nullable_to_non_nullable
              as SchoolModel,
    ));
  }
}

/// @nodoc

class _SaveFailed implements SchoolState {
  const _SaveFailed(this.message);

  final String message;

  /// Create a copy of SchoolState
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
    return 'SchoolState.saveFailed(message: $message)';
  }
}

/// @nodoc
abstract mixin class _$SaveFailedCopyWith<$Res>
    implements $SchoolStateCopyWith<$Res> {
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

  /// Create a copy of SchoolState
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

class _Created implements SchoolState {
  const _Created(this.school, this.adminEmail, this.adminPassword);

  final SchoolModel school;
  final String adminEmail;
  final String adminPassword;

  /// Create a copy of SchoolState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CreatedCopyWith<_Created> get copyWith =>
      __$CreatedCopyWithImpl<_Created>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Created &&
            (identical(other.school, school) || other.school == school) &&
            (identical(other.adminEmail, adminEmail) ||
                other.adminEmail == adminEmail) &&
            (identical(other.adminPassword, adminPassword) ||
                other.adminPassword == adminPassword));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, school, adminEmail, adminPassword);

  @override
  String toString() {
    return 'SchoolState.created(school: $school, adminEmail: $adminEmail, adminPassword: $adminPassword)';
  }
}

/// @nodoc
abstract mixin class _$CreatedCopyWith<$Res>
    implements $SchoolStateCopyWith<$Res> {
  factory _$CreatedCopyWith(_Created value, $Res Function(_Created) _then) =
      __$CreatedCopyWithImpl;
  @useResult
  $Res call({SchoolModel school, String adminEmail, String adminPassword});
}

/// @nodoc
class __$CreatedCopyWithImpl<$Res> implements _$CreatedCopyWith<$Res> {
  __$CreatedCopyWithImpl(this._self, this._then);

  final _Created _self;
  final $Res Function(_Created) _then;

  /// Create a copy of SchoolState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? school = null,
    Object? adminEmail = null,
    Object? adminPassword = null,
  }) {
    return _then(_Created(
      null == school
          ? _self.school
          : school // ignore: cast_nullable_to_non_nullable
              as SchoolModel,
      null == adminEmail
          ? _self.adminEmail
          : adminEmail // ignore: cast_nullable_to_non_nullable
              as String,
      null == adminPassword
          ? _self.adminPassword
          : adminPassword // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
