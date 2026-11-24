// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'provision_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProvisionEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ProvisionEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ProvisionEvent()';
  }
}

/// @nodoc
class $ProvisionEventCopyWith<$Res> {
  $ProvisionEventCopyWith(ProvisionEvent _, $Res Function(ProvisionEvent) __);
}

/// Adds pattern-matching-related methods to [ProvisionEvent].
extension ProvisionEventPatterns on ProvisionEvent {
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
    TResult Function(_Scan value)? scan,
    TResult Function(_StopScan value)? stopScan,
    TResult Function(_Select value)? select,
    TResult Function(_SubmitPin value)? submitPin,
    TResult Function(_Send value)? send,
    TResult Function(_Cancel value)? cancel,
    TResult Function(_Reset value)? reset,
    TResult Function(_DeviceFound value)? deviceFound,
    TResult Function(_ScanFailed value)? scanFailed,
    TResult Function(_Lost value)? lost,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Scan() when scan != null:
        return scan(_that);
      case _StopScan() when stopScan != null:
        return stopScan(_that);
      case _Select() when select != null:
        return select(_that);
      case _SubmitPin() when submitPin != null:
        return submitPin(_that);
      case _Send() when send != null:
        return send(_that);
      case _Cancel() when cancel != null:
        return cancel(_that);
      case _Reset() when reset != null:
        return reset(_that);
      case _DeviceFound() when deviceFound != null:
        return deviceFound(_that);
      case _ScanFailed() when scanFailed != null:
        return scanFailed(_that);
      case _Lost() when lost != null:
        return lost(_that);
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
    required TResult Function(_Scan value) scan,
    required TResult Function(_StopScan value) stopScan,
    required TResult Function(_Select value) select,
    required TResult Function(_SubmitPin value) submitPin,
    required TResult Function(_Send value) send,
    required TResult Function(_Cancel value) cancel,
    required TResult Function(_Reset value) reset,
    required TResult Function(_DeviceFound value) deviceFound,
    required TResult Function(_ScanFailed value) scanFailed,
    required TResult Function(_Lost value) lost,
  }) {
    final _that = this;
    switch (_that) {
      case _Scan():
        return scan(_that);
      case _StopScan():
        return stopScan(_that);
      case _Select():
        return select(_that);
      case _SubmitPin():
        return submitPin(_that);
      case _Send():
        return send(_that);
      case _Cancel():
        return cancel(_that);
      case _Reset():
        return reset(_that);
      case _DeviceFound():
        return deviceFound(_that);
      case _ScanFailed():
        return scanFailed(_that);
      case _Lost():
        return lost(_that);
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
    TResult? Function(_Scan value)? scan,
    TResult? Function(_StopScan value)? stopScan,
    TResult? Function(_Select value)? select,
    TResult? Function(_SubmitPin value)? submitPin,
    TResult? Function(_Send value)? send,
    TResult? Function(_Cancel value)? cancel,
    TResult? Function(_Reset value)? reset,
    TResult? Function(_DeviceFound value)? deviceFound,
    TResult? Function(_ScanFailed value)? scanFailed,
    TResult? Function(_Lost value)? lost,
  }) {
    final _that = this;
    switch (_that) {
      case _Scan() when scan != null:
        return scan(_that);
      case _StopScan() when stopScan != null:
        return stopScan(_that);
      case _Select() when select != null:
        return select(_that);
      case _SubmitPin() when submitPin != null:
        return submitPin(_that);
      case _Send() when send != null:
        return send(_that);
      case _Cancel() when cancel != null:
        return cancel(_that);
      case _Reset() when reset != null:
        return reset(_that);
      case _DeviceFound() when deviceFound != null:
        return deviceFound(_that);
      case _ScanFailed() when scanFailed != null:
        return scanFailed(_that);
      case _Lost() when lost != null:
        return lost(_that);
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
    TResult Function()? scan,
    TResult Function()? stopScan,
    TResult Function(BleDeviceModel device)? select,
    TResult Function(String pin)? submitPin,
    TResult Function(ProvisionRequestModel request)? send,
    TResult Function()? cancel,
    TResult Function()? reset,
    TResult Function(BleDeviceModel device)? deviceFound,
    TResult Function()? scanFailed,
    TResult Function()? lost,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Scan() when scan != null:
        return scan();
      case _StopScan() when stopScan != null:
        return stopScan();
      case _Select() when select != null:
        return select(_that.device);
      case _SubmitPin() when submitPin != null:
        return submitPin(_that.pin);
      case _Send() when send != null:
        return send(_that.request);
      case _Cancel() when cancel != null:
        return cancel();
      case _Reset() when reset != null:
        return reset();
      case _DeviceFound() when deviceFound != null:
        return deviceFound(_that.device);
      case _ScanFailed() when scanFailed != null:
        return scanFailed();
      case _Lost() when lost != null:
        return lost();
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
    required TResult Function() scan,
    required TResult Function() stopScan,
    required TResult Function(BleDeviceModel device) select,
    required TResult Function(String pin) submitPin,
    required TResult Function(ProvisionRequestModel request) send,
    required TResult Function() cancel,
    required TResult Function() reset,
    required TResult Function(BleDeviceModel device) deviceFound,
    required TResult Function() scanFailed,
    required TResult Function() lost,
  }) {
    final _that = this;
    switch (_that) {
      case _Scan():
        return scan();
      case _StopScan():
        return stopScan();
      case _Select():
        return select(_that.device);
      case _SubmitPin():
        return submitPin(_that.pin);
      case _Send():
        return send(_that.request);
      case _Cancel():
        return cancel();
      case _Reset():
        return reset();
      case _DeviceFound():
        return deviceFound(_that.device);
      case _ScanFailed():
        return scanFailed();
      case _Lost():
        return lost();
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
    TResult? Function()? scan,
    TResult? Function()? stopScan,
    TResult? Function(BleDeviceModel device)? select,
    TResult? Function(String pin)? submitPin,
    TResult? Function(ProvisionRequestModel request)? send,
    TResult? Function()? cancel,
    TResult? Function()? reset,
    TResult? Function(BleDeviceModel device)? deviceFound,
    TResult? Function()? scanFailed,
    TResult? Function()? lost,
  }) {
    final _that = this;
    switch (_that) {
      case _Scan() when scan != null:
        return scan();
      case _StopScan() when stopScan != null:
        return stopScan();
      case _Select() when select != null:
        return select(_that.device);
      case _SubmitPin() when submitPin != null:
        return submitPin(_that.pin);
      case _Send() when send != null:
        return send(_that.request);
      case _Cancel() when cancel != null:
        return cancel();
      case _Reset() when reset != null:
        return reset();
      case _DeviceFound() when deviceFound != null:
        return deviceFound(_that.device);
      case _ScanFailed() when scanFailed != null:
        return scanFailed();
      case _Lost() when lost != null:
        return lost();
      case _:
        return null;
    }
  }
}

/// @nodoc

class _Scan implements ProvisionEvent {
  const _Scan();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _Scan);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ProvisionEvent.scan()';
  }
}

/// @nodoc

class _StopScan implements ProvisionEvent {
  const _StopScan();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _StopScan);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ProvisionEvent.stopScan()';
  }
}

/// @nodoc

class _Select implements ProvisionEvent {
  const _Select(this.device);

  final BleDeviceModel device;

  /// Create a copy of ProvisionEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SelectCopyWith<_Select> get copyWith =>
      __$SelectCopyWithImpl<_Select>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Select &&
            (identical(other.device, device) || other.device == device));
  }

  @override
  int get hashCode => Object.hash(runtimeType, device);

  @override
  String toString() {
    return 'ProvisionEvent.select(device: $device)';
  }
}

/// @nodoc
abstract mixin class _$SelectCopyWith<$Res>
    implements $ProvisionEventCopyWith<$Res> {
  factory _$SelectCopyWith(_Select value, $Res Function(_Select) _then) =
      __$SelectCopyWithImpl;
  @useResult
  $Res call({BleDeviceModel device});
}

/// @nodoc
class __$SelectCopyWithImpl<$Res> implements _$SelectCopyWith<$Res> {
  __$SelectCopyWithImpl(this._self, this._then);

  final _Select _self;
  final $Res Function(_Select) _then;

  /// Create a copy of ProvisionEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? device = null,
  }) {
    return _then(_Select(
      null == device
          ? _self.device
          : device // ignore: cast_nullable_to_non_nullable
              as BleDeviceModel,
    ));
  }
}

/// @nodoc

class _SubmitPin implements ProvisionEvent {
  const _SubmitPin(this.pin);

  final String pin;

  /// Create a copy of ProvisionEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SubmitPinCopyWith<_SubmitPin> get copyWith =>
      __$SubmitPinCopyWithImpl<_SubmitPin>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SubmitPin &&
            (identical(other.pin, pin) || other.pin == pin));
  }

  @override
  int get hashCode => Object.hash(runtimeType, pin);

  @override
  String toString() {
    return 'ProvisionEvent.submitPin(pin: $pin)';
  }
}

/// @nodoc
abstract mixin class _$SubmitPinCopyWith<$Res>
    implements $ProvisionEventCopyWith<$Res> {
  factory _$SubmitPinCopyWith(
          _SubmitPin value, $Res Function(_SubmitPin) _then) =
      __$SubmitPinCopyWithImpl;
  @useResult
  $Res call({String pin});
}

/// @nodoc
class __$SubmitPinCopyWithImpl<$Res> implements _$SubmitPinCopyWith<$Res> {
  __$SubmitPinCopyWithImpl(this._self, this._then);

  final _SubmitPin _self;
  final $Res Function(_SubmitPin) _then;

  /// Create a copy of ProvisionEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? pin = null,
  }) {
    return _then(_SubmitPin(
      null == pin
          ? _self.pin
          : pin // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _Send implements ProvisionEvent {
  const _Send(this.request);

  final ProvisionRequestModel request;

  /// Create a copy of ProvisionEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SendCopyWith<_Send> get copyWith =>
      __$SendCopyWithImpl<_Send>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Send &&
            (identical(other.request, request) || other.request == request));
  }

  @override
  int get hashCode => Object.hash(runtimeType, request);

  @override
  String toString() {
    return 'ProvisionEvent.send(request: $request)';
  }
}

/// @nodoc
abstract mixin class _$SendCopyWith<$Res>
    implements $ProvisionEventCopyWith<$Res> {
  factory _$SendCopyWith(_Send value, $Res Function(_Send) _then) =
      __$SendCopyWithImpl;
  @useResult
  $Res call({ProvisionRequestModel request});
}

/// @nodoc
class __$SendCopyWithImpl<$Res> implements _$SendCopyWith<$Res> {
  __$SendCopyWithImpl(this._self, this._then);

  final _Send _self;
  final $Res Function(_Send) _then;

  /// Create a copy of ProvisionEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? request = null,
  }) {
    return _then(_Send(
      null == request
          ? _self.request
          : request // ignore: cast_nullable_to_non_nullable
              as ProvisionRequestModel,
    ));
  }
}

/// @nodoc

class _Cancel implements ProvisionEvent {
  const _Cancel();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _Cancel);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ProvisionEvent.cancel()';
  }
}

/// @nodoc

class _Reset implements ProvisionEvent {
  const _Reset();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _Reset);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ProvisionEvent.reset()';
  }
}

/// @nodoc

class _DeviceFound implements ProvisionEvent {
  const _DeviceFound(this.device);

  final BleDeviceModel device;

  /// Create a copy of ProvisionEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$DeviceFoundCopyWith<_DeviceFound> get copyWith =>
      __$DeviceFoundCopyWithImpl<_DeviceFound>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _DeviceFound &&
            (identical(other.device, device) || other.device == device));
  }

  @override
  int get hashCode => Object.hash(runtimeType, device);

  @override
  String toString() {
    return 'ProvisionEvent.deviceFound(device: $device)';
  }
}

/// @nodoc
abstract mixin class _$DeviceFoundCopyWith<$Res>
    implements $ProvisionEventCopyWith<$Res> {
  factory _$DeviceFoundCopyWith(
          _DeviceFound value, $Res Function(_DeviceFound) _then) =
      __$DeviceFoundCopyWithImpl;
  @useResult
  $Res call({BleDeviceModel device});
}

/// @nodoc
class __$DeviceFoundCopyWithImpl<$Res> implements _$DeviceFoundCopyWith<$Res> {
  __$DeviceFoundCopyWithImpl(this._self, this._then);

  final _DeviceFound _self;
  final $Res Function(_DeviceFound) _then;

  /// Create a copy of ProvisionEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? device = null,
  }) {
    return _then(_DeviceFound(
      null == device
          ? _self.device
          : device // ignore: cast_nullable_to_non_nullable
              as BleDeviceModel,
    ));
  }
}

/// @nodoc

class _ScanFailed implements ProvisionEvent {
  const _ScanFailed();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _ScanFailed);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ProvisionEvent.scanFailed()';
  }
}

/// @nodoc

class _Lost implements ProvisionEvent {
  const _Lost();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _Lost);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ProvisionEvent.lost()';
  }
}

/// @nodoc
mixin _$ProvisionState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ProvisionState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ProvisionState()';
  }
}

/// @nodoc
class $ProvisionStateCopyWith<$Res> {
  $ProvisionStateCopyWith(ProvisionState _, $Res Function(ProvisionState) __);
}

/// Adds pattern-matching-related methods to [ProvisionState].
extension ProvisionStatePatterns on ProvisionState {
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
    TResult Function(_Scanning value)? scanning,
    TResult Function(_Found value)? found,
    TResult Function(_Connecting value)? connecting,
    TResult Function(_NeedPin value)? needPin,
    TResult Function(_CheckingPin value)? checkingPin,
    TResult Function(_NeedConfig value)? needConfig,
    TResult Function(_Sending value)? sending,
    TResult Function(_Failed value)? failed,
    TResult Function(_Done value)? done,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Initial() when initial != null:
        return initial(_that);
      case _Scanning() when scanning != null:
        return scanning(_that);
      case _Found() when found != null:
        return found(_that);
      case _Connecting() when connecting != null:
        return connecting(_that);
      case _NeedPin() when needPin != null:
        return needPin(_that);
      case _CheckingPin() when checkingPin != null:
        return checkingPin(_that);
      case _NeedConfig() when needConfig != null:
        return needConfig(_that);
      case _Sending() when sending != null:
        return sending(_that);
      case _Failed() when failed != null:
        return failed(_that);
      case _Done() when done != null:
        return done(_that);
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
    required TResult Function(_Scanning value) scanning,
    required TResult Function(_Found value) found,
    required TResult Function(_Connecting value) connecting,
    required TResult Function(_NeedPin value) needPin,
    required TResult Function(_CheckingPin value) checkingPin,
    required TResult Function(_NeedConfig value) needConfig,
    required TResult Function(_Sending value) sending,
    required TResult Function(_Failed value) failed,
    required TResult Function(_Done value) done,
  }) {
    final _that = this;
    switch (_that) {
      case _Initial():
        return initial(_that);
      case _Scanning():
        return scanning(_that);
      case _Found():
        return found(_that);
      case _Connecting():
        return connecting(_that);
      case _NeedPin():
        return needPin(_that);
      case _CheckingPin():
        return checkingPin(_that);
      case _NeedConfig():
        return needConfig(_that);
      case _Sending():
        return sending(_that);
      case _Failed():
        return failed(_that);
      case _Done():
        return done(_that);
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
    TResult? Function(_Scanning value)? scanning,
    TResult? Function(_Found value)? found,
    TResult? Function(_Connecting value)? connecting,
    TResult? Function(_NeedPin value)? needPin,
    TResult? Function(_CheckingPin value)? checkingPin,
    TResult? Function(_NeedConfig value)? needConfig,
    TResult? Function(_Sending value)? sending,
    TResult? Function(_Failed value)? failed,
    TResult? Function(_Done value)? done,
  }) {
    final _that = this;
    switch (_that) {
      case _Initial() when initial != null:
        return initial(_that);
      case _Scanning() when scanning != null:
        return scanning(_that);
      case _Found() when found != null:
        return found(_that);
      case _Connecting() when connecting != null:
        return connecting(_that);
      case _NeedPin() when needPin != null:
        return needPin(_that);
      case _CheckingPin() when checkingPin != null:
        return checkingPin(_that);
      case _NeedConfig() when needConfig != null:
        return needConfig(_that);
      case _Sending() when sending != null:
        return sending(_that);
      case _Failed() when failed != null:
        return failed(_that);
      case _Done() when done != null:
        return done(_that);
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
    TResult Function(List<BleDeviceModel> devices)? scanning,
    TResult Function(List<BleDeviceModel> devices, String? message)? found,
    TResult Function(BleDeviceModel device)? connecting,
    TResult Function(BleDeviceModel device, String? message)? needPin,
    TResult Function(BleDeviceModel device)? checkingPin,
    TResult Function(BleDeviceModel device, String? message)? needConfig,
    TResult Function(BleDeviceModel device)? sending,
    TResult Function(String message)? failed,
    TResult Function(String message)? done,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Initial() when initial != null:
        return initial();
      case _Scanning() when scanning != null:
        return scanning(_that.devices);
      case _Found() when found != null:
        return found(_that.devices, _that.message);
      case _Connecting() when connecting != null:
        return connecting(_that.device);
      case _NeedPin() when needPin != null:
        return needPin(_that.device, _that.message);
      case _CheckingPin() when checkingPin != null:
        return checkingPin(_that.device);
      case _NeedConfig() when needConfig != null:
        return needConfig(_that.device, _that.message);
      case _Sending() when sending != null:
        return sending(_that.device);
      case _Failed() when failed != null:
        return failed(_that.message);
      case _Done() when done != null:
        return done(_that.message);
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
    required TResult Function(List<BleDeviceModel> devices) scanning,
    required TResult Function(List<BleDeviceModel> devices, String? message)
        found,
    required TResult Function(BleDeviceModel device) connecting,
    required TResult Function(BleDeviceModel device, String? message) needPin,
    required TResult Function(BleDeviceModel device) checkingPin,
    required TResult Function(BleDeviceModel device, String? message)
        needConfig,
    required TResult Function(BleDeviceModel device) sending,
    required TResult Function(String message) failed,
    required TResult Function(String message) done,
  }) {
    final _that = this;
    switch (_that) {
      case _Initial():
        return initial();
      case _Scanning():
        return scanning(_that.devices);
      case _Found():
        return found(_that.devices, _that.message);
      case _Connecting():
        return connecting(_that.device);
      case _NeedPin():
        return needPin(_that.device, _that.message);
      case _CheckingPin():
        return checkingPin(_that.device);
      case _NeedConfig():
        return needConfig(_that.device, _that.message);
      case _Sending():
        return sending(_that.device);
      case _Failed():
        return failed(_that.message);
      case _Done():
        return done(_that.message);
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
    TResult? Function(List<BleDeviceModel> devices)? scanning,
    TResult? Function(List<BleDeviceModel> devices, String? message)? found,
    TResult? Function(BleDeviceModel device)? connecting,
    TResult? Function(BleDeviceModel device, String? message)? needPin,
    TResult? Function(BleDeviceModel device)? checkingPin,
    TResult? Function(BleDeviceModel device, String? message)? needConfig,
    TResult? Function(BleDeviceModel device)? sending,
    TResult? Function(String message)? failed,
    TResult? Function(String message)? done,
  }) {
    final _that = this;
    switch (_that) {
      case _Initial() when initial != null:
        return initial();
      case _Scanning() when scanning != null:
        return scanning(_that.devices);
      case _Found() when found != null:
        return found(_that.devices, _that.message);
      case _Connecting() when connecting != null:
        return connecting(_that.device);
      case _NeedPin() when needPin != null:
        return needPin(_that.device, _that.message);
      case _CheckingPin() when checkingPin != null:
        return checkingPin(_that.device);
      case _NeedConfig() when needConfig != null:
        return needConfig(_that.device, _that.message);
      case _Sending() when sending != null:
        return sending(_that.device);
      case _Failed() when failed != null:
        return failed(_that.message);
      case _Done() when done != null:
        return done(_that.message);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _Initial implements ProvisionState {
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
    return 'ProvisionState.initial()';
  }
}

/// @nodoc

class _Scanning implements ProvisionState {
  const _Scanning(final List<BleDeviceModel> devices) : _devices = devices;

  final List<BleDeviceModel> _devices;
  List<BleDeviceModel> get devices {
    if (_devices is EqualUnmodifiableListView) return _devices;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_devices);
  }

  /// Create a copy of ProvisionState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ScanningCopyWith<_Scanning> get copyWith =>
      __$ScanningCopyWithImpl<_Scanning>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Scanning &&
            const DeepCollectionEquality().equals(other._devices, _devices));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_devices));

  @override
  String toString() {
    return 'ProvisionState.scanning(devices: $devices)';
  }
}

/// @nodoc
abstract mixin class _$ScanningCopyWith<$Res>
    implements $ProvisionStateCopyWith<$Res> {
  factory _$ScanningCopyWith(_Scanning value, $Res Function(_Scanning) _then) =
      __$ScanningCopyWithImpl;
  @useResult
  $Res call({List<BleDeviceModel> devices});
}

/// @nodoc
class __$ScanningCopyWithImpl<$Res> implements _$ScanningCopyWith<$Res> {
  __$ScanningCopyWithImpl(this._self, this._then);

  final _Scanning _self;
  final $Res Function(_Scanning) _then;

  /// Create a copy of ProvisionState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? devices = null,
  }) {
    return _then(_Scanning(
      null == devices
          ? _self._devices
          : devices // ignore: cast_nullable_to_non_nullable
              as List<BleDeviceModel>,
    ));
  }
}

/// @nodoc

class _Found implements ProvisionState {
  const _Found(final List<BleDeviceModel> devices, {this.message})
      : _devices = devices;

  final List<BleDeviceModel> _devices;
  List<BleDeviceModel> get devices {
    if (_devices is EqualUnmodifiableListView) return _devices;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_devices);
  }

  final String? message;

  /// Create a copy of ProvisionState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$FoundCopyWith<_Found> get copyWith =>
      __$FoundCopyWithImpl<_Found>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Found &&
            const DeepCollectionEquality().equals(other._devices, _devices) &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_devices), message);

  @override
  String toString() {
    return 'ProvisionState.found(devices: $devices, message: $message)';
  }
}

/// @nodoc
abstract mixin class _$FoundCopyWith<$Res>
    implements $ProvisionStateCopyWith<$Res> {
  factory _$FoundCopyWith(_Found value, $Res Function(_Found) _then) =
      __$FoundCopyWithImpl;
  @useResult
  $Res call({List<BleDeviceModel> devices, String? message});
}

/// @nodoc
class __$FoundCopyWithImpl<$Res> implements _$FoundCopyWith<$Res> {
  __$FoundCopyWithImpl(this._self, this._then);

  final _Found _self;
  final $Res Function(_Found) _then;

  /// Create a copy of ProvisionState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? devices = null,
    Object? message = freezed,
  }) {
    return _then(_Found(
      null == devices
          ? _self._devices
          : devices // ignore: cast_nullable_to_non_nullable
              as List<BleDeviceModel>,
      message: freezed == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _Connecting implements ProvisionState {
  const _Connecting(this.device);

  final BleDeviceModel device;

  /// Create a copy of ProvisionState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ConnectingCopyWith<_Connecting> get copyWith =>
      __$ConnectingCopyWithImpl<_Connecting>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Connecting &&
            (identical(other.device, device) || other.device == device));
  }

  @override
  int get hashCode => Object.hash(runtimeType, device);

  @override
  String toString() {
    return 'ProvisionState.connecting(device: $device)';
  }
}

/// @nodoc
abstract mixin class _$ConnectingCopyWith<$Res>
    implements $ProvisionStateCopyWith<$Res> {
  factory _$ConnectingCopyWith(
          _Connecting value, $Res Function(_Connecting) _then) =
      __$ConnectingCopyWithImpl;
  @useResult
  $Res call({BleDeviceModel device});
}

/// @nodoc
class __$ConnectingCopyWithImpl<$Res> implements _$ConnectingCopyWith<$Res> {
  __$ConnectingCopyWithImpl(this._self, this._then);

  final _Connecting _self;
  final $Res Function(_Connecting) _then;

  /// Create a copy of ProvisionState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? device = null,
  }) {
    return _then(_Connecting(
      null == device
          ? _self.device
          : device // ignore: cast_nullable_to_non_nullable
              as BleDeviceModel,
    ));
  }
}

/// @nodoc

class _NeedPin implements ProvisionState {
  const _NeedPin(this.device, {this.message});

  final BleDeviceModel device;
  final String? message;

  /// Create a copy of ProvisionState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$NeedPinCopyWith<_NeedPin> get copyWith =>
      __$NeedPinCopyWithImpl<_NeedPin>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _NeedPin &&
            (identical(other.device, device) || other.device == device) &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, device, message);

  @override
  String toString() {
    return 'ProvisionState.needPin(device: $device, message: $message)';
  }
}

/// @nodoc
abstract mixin class _$NeedPinCopyWith<$Res>
    implements $ProvisionStateCopyWith<$Res> {
  factory _$NeedPinCopyWith(_NeedPin value, $Res Function(_NeedPin) _then) =
      __$NeedPinCopyWithImpl;
  @useResult
  $Res call({BleDeviceModel device, String? message});
}

/// @nodoc
class __$NeedPinCopyWithImpl<$Res> implements _$NeedPinCopyWith<$Res> {
  __$NeedPinCopyWithImpl(this._self, this._then);

  final _NeedPin _self;
  final $Res Function(_NeedPin) _then;

  /// Create a copy of ProvisionState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? device = null,
    Object? message = freezed,
  }) {
    return _then(_NeedPin(
      null == device
          ? _self.device
          : device // ignore: cast_nullable_to_non_nullable
              as BleDeviceModel,
      message: freezed == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _CheckingPin implements ProvisionState {
  const _CheckingPin(this.device);

  final BleDeviceModel device;

  /// Create a copy of ProvisionState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CheckingPinCopyWith<_CheckingPin> get copyWith =>
      __$CheckingPinCopyWithImpl<_CheckingPin>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CheckingPin &&
            (identical(other.device, device) || other.device == device));
  }

  @override
  int get hashCode => Object.hash(runtimeType, device);

  @override
  String toString() {
    return 'ProvisionState.checkingPin(device: $device)';
  }
}

/// @nodoc
abstract mixin class _$CheckingPinCopyWith<$Res>
    implements $ProvisionStateCopyWith<$Res> {
  factory _$CheckingPinCopyWith(
          _CheckingPin value, $Res Function(_CheckingPin) _then) =
      __$CheckingPinCopyWithImpl;
  @useResult
  $Res call({BleDeviceModel device});
}

/// @nodoc
class __$CheckingPinCopyWithImpl<$Res> implements _$CheckingPinCopyWith<$Res> {
  __$CheckingPinCopyWithImpl(this._self, this._then);

  final _CheckingPin _self;
  final $Res Function(_CheckingPin) _then;

  /// Create a copy of ProvisionState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? device = null,
  }) {
    return _then(_CheckingPin(
      null == device
          ? _self.device
          : device // ignore: cast_nullable_to_non_nullable
              as BleDeviceModel,
    ));
  }
}

/// @nodoc

class _NeedConfig implements ProvisionState {
  const _NeedConfig(this.device, {this.message});

  final BleDeviceModel device;
  final String? message;

  /// Create a copy of ProvisionState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$NeedConfigCopyWith<_NeedConfig> get copyWith =>
      __$NeedConfigCopyWithImpl<_NeedConfig>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _NeedConfig &&
            (identical(other.device, device) || other.device == device) &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, device, message);

  @override
  String toString() {
    return 'ProvisionState.needConfig(device: $device, message: $message)';
  }
}

/// @nodoc
abstract mixin class _$NeedConfigCopyWith<$Res>
    implements $ProvisionStateCopyWith<$Res> {
  factory _$NeedConfigCopyWith(
          _NeedConfig value, $Res Function(_NeedConfig) _then) =
      __$NeedConfigCopyWithImpl;
  @useResult
  $Res call({BleDeviceModel device, String? message});
}

/// @nodoc
class __$NeedConfigCopyWithImpl<$Res> implements _$NeedConfigCopyWith<$Res> {
  __$NeedConfigCopyWithImpl(this._self, this._then);

  final _NeedConfig _self;
  final $Res Function(_NeedConfig) _then;

  /// Create a copy of ProvisionState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? device = null,
    Object? message = freezed,
  }) {
    return _then(_NeedConfig(
      null == device
          ? _self.device
          : device // ignore: cast_nullable_to_non_nullable
              as BleDeviceModel,
      message: freezed == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _Sending implements ProvisionState {
  const _Sending(this.device);

  final BleDeviceModel device;

  /// Create a copy of ProvisionState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SendingCopyWith<_Sending> get copyWith =>
      __$SendingCopyWithImpl<_Sending>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Sending &&
            (identical(other.device, device) || other.device == device));
  }

  @override
  int get hashCode => Object.hash(runtimeType, device);

  @override
  String toString() {
    return 'ProvisionState.sending(device: $device)';
  }
}

/// @nodoc
abstract mixin class _$SendingCopyWith<$Res>
    implements $ProvisionStateCopyWith<$Res> {
  factory _$SendingCopyWith(_Sending value, $Res Function(_Sending) _then) =
      __$SendingCopyWithImpl;
  @useResult
  $Res call({BleDeviceModel device});
}

/// @nodoc
class __$SendingCopyWithImpl<$Res> implements _$SendingCopyWith<$Res> {
  __$SendingCopyWithImpl(this._self, this._then);

  final _Sending _self;
  final $Res Function(_Sending) _then;

  /// Create a copy of ProvisionState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? device = null,
  }) {
    return _then(_Sending(
      null == device
          ? _self.device
          : device // ignore: cast_nullable_to_non_nullable
              as BleDeviceModel,
    ));
  }
}

/// @nodoc

class _Failed implements ProvisionState {
  const _Failed(this.message);

  final String message;

  /// Create a copy of ProvisionState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$FailedCopyWith<_Failed> get copyWith =>
      __$FailedCopyWithImpl<_Failed>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Failed &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'ProvisionState.failed(message: $message)';
  }
}

/// @nodoc
abstract mixin class _$FailedCopyWith<$Res>
    implements $ProvisionStateCopyWith<$Res> {
  factory _$FailedCopyWith(_Failed value, $Res Function(_Failed) _then) =
      __$FailedCopyWithImpl;
  @useResult
  $Res call({String message});
}

/// @nodoc
class __$FailedCopyWithImpl<$Res> implements _$FailedCopyWith<$Res> {
  __$FailedCopyWithImpl(this._self, this._then);

  final _Failed _self;
  final $Res Function(_Failed) _then;

  /// Create a copy of ProvisionState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
  }) {
    return _then(_Failed(
      null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _Done implements ProvisionState {
  const _Done(this.message);

  final String message;

  /// Create a copy of ProvisionState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$DoneCopyWith<_Done> get copyWith =>
      __$DoneCopyWithImpl<_Done>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Done &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'ProvisionState.done(message: $message)';
  }
}

/// @nodoc
abstract mixin class _$DoneCopyWith<$Res>
    implements $ProvisionStateCopyWith<$Res> {
  factory _$DoneCopyWith(_Done value, $Res Function(_Done) _then) =
      __$DoneCopyWithImpl;
  @useResult
  $Res call({String message});
}

/// @nodoc
class __$DoneCopyWithImpl<$Res> implements _$DoneCopyWith<$Res> {
  __$DoneCopyWithImpl(this._self, this._then);

  final _Done _self;
  final $Res Function(_Done) _then;

  /// Create a copy of ProvisionState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
  }) {
    return _then(_Done(
      null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
