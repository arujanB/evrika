// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'qr_payment_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$QrPaymentState {

 QrPaymentStage get stage; Order? get order; CheckoutConfig? get config;/// Сколько ещё действует QR.
 Duration get remaining;/// Ошибка загрузки ([QrPaymentStage.error]) или «Повторить» (SnackBar).
 Failure? get failure;/// Идёт «Повторить»: кнопка неактивна.
 bool get isRestarting;
/// Create a copy of QrPaymentState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QrPaymentStateCopyWith<QrPaymentState> get copyWith => _$QrPaymentStateCopyWithImpl<QrPaymentState>(this as QrPaymentState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as QrPaymentState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QrPaymentState&&(identical(other.stage, _this.stage) || other.stage == _this.stage)&&(identical(other.order, _this.order) || other.order == _this.order)&&(identical(other.config, _this.config) || other.config == _this.config)&&(identical(other.remaining, _this.remaining) || other.remaining == _this.remaining)&&(identical(other.failure, _this.failure) || other.failure == _this.failure)&&(identical(other.isRestarting, _this.isRestarting) || other.isRestarting == _this.isRestarting));
}


@override
int get hashCode {
  final _this = this as QrPaymentState;
  return Object.hash(runtimeType,_this.stage,_this.order,_this.config,_this.remaining,_this.failure,_this.isRestarting);
}

@override
String toString() {
  final _this = this as QrPaymentState;
  return 'QrPaymentState(stage: ${_this.stage}, order: ${_this.order}, config: ${_this.config}, remaining: ${_this.remaining}, failure: ${_this.failure}, isRestarting: ${_this.isRestarting})';
}


}

/// @nodoc
abstract mixin class $QrPaymentStateCopyWith<$Res>  {
  factory $QrPaymentStateCopyWith(QrPaymentState value, $Res Function(QrPaymentState) _then) = _$QrPaymentStateCopyWithImpl;
@useResult
$Res call({
 QrPaymentStage stage, Order? order, CheckoutConfig? config, Duration remaining, Failure? failure, bool isRestarting
});


$OrderCopyWith<$Res>? get order;$CheckoutConfigCopyWith<$Res>? get config;

}
/// @nodoc
class _$QrPaymentStateCopyWithImpl<$Res>
    implements $QrPaymentStateCopyWith<$Res> {
  _$QrPaymentStateCopyWithImpl(this._self, this._then);

  final QrPaymentState _self;
  final $Res Function(QrPaymentState) _then;

/// Create a copy of QrPaymentState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? stage = null,Object? order = freezed,Object? config = freezed,Object? remaining = null,Object? failure = freezed,Object? isRestarting = null,}) {
  return _then(QrPaymentState(
stage: null == stage ? _self.stage : stage // ignore: cast_nullable_to_non_nullable
as QrPaymentStage,order: freezed == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as Order?,config: freezed == config ? _self.config : config // ignore: cast_nullable_to_non_nullable
as CheckoutConfig?,remaining: null == remaining ? _self.remaining : remaining // ignore: cast_nullable_to_non_nullable
as Duration,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,isRestarting: null == isRestarting ? _self.isRestarting : isRestarting // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of QrPaymentState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrderCopyWith<$Res>? get order {
    if (_self.order == null) {
    return null;
  }

  return $OrderCopyWith<$Res>(_self.order!, (value) {
    return _then(_self.copyWith(order: value));
  });
}/// Create a copy of QrPaymentState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CheckoutConfigCopyWith<$Res>? get config {
    if (_self.config == null) {
    return null;
  }

  return $CheckoutConfigCopyWith<$Res>(_self.config!, (value) {
    return _then(_self.copyWith(config: value));
  });
}
}


/// Adds pattern-matching-related methods to [QrPaymentState].
extension QrPaymentStatePatterns on QrPaymentState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QrPaymentState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QrPaymentState() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QrPaymentState value)  $default,){
final _that = this;
switch (_that) {
case _QrPaymentState():
return $default(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QrPaymentState value)?  $default,){
final _that = this;
switch (_that) {
case _QrPaymentState() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( QrPaymentStage stage,  Order? order,  CheckoutConfig? config,  Duration remaining,  Failure? failure,  bool isRestarting)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QrPaymentState() when $default != null:
return $default(_that.stage,_that.order,_that.config,_that.remaining,_that.failure,_that.isRestarting);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( QrPaymentStage stage,  Order? order,  CheckoutConfig? config,  Duration remaining,  Failure? failure,  bool isRestarting)  $default,) {final _that = this;
switch (_that) {
case _QrPaymentState():
return $default(_that.stage,_that.order,_that.config,_that.remaining,_that.failure,_that.isRestarting);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( QrPaymentStage stage,  Order? order,  CheckoutConfig? config,  Duration remaining,  Failure? failure,  bool isRestarting)?  $default,) {final _that = this;
switch (_that) {
case _QrPaymentState() when $default != null:
return $default(_that.stage,_that.order,_that.config,_that.remaining,_that.failure,_that.isRestarting);case _:
  return null;

}
}

}

/// @nodoc


class _QrPaymentState implements QrPaymentState {
  const _QrPaymentState({this.stage = QrPaymentStage.loading, this.order, this.config, this.remaining = Duration.zero, this.failure, this.isRestarting = false});
  

@override@JsonKey() final  QrPaymentStage stage;
@override final  Order? order;
@override final  CheckoutConfig? config;
/// Сколько ещё действует QR.
@override@JsonKey() final  Duration remaining;
/// Ошибка загрузки ([QrPaymentStage.error]) или «Повторить» (SnackBar).
@override final  Failure? failure;
/// Идёт «Повторить»: кнопка неактивна.
@override@JsonKey() final  bool isRestarting;

/// Create a copy of QrPaymentState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QrPaymentStateCopyWith<_QrPaymentState> get copyWith => __$QrPaymentStateCopyWithImpl<_QrPaymentState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _QrPaymentState&&(identical(other.stage, stage) || other.stage == stage)&&(identical(other.order, order) || other.order == order)&&(identical(other.config, config) || other.config == config)&&(identical(other.remaining, remaining) || other.remaining == remaining)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.isRestarting, isRestarting) || other.isRestarting == isRestarting));
}


@override
int get hashCode {
    return Object.hash(runtimeType,stage,order,config,remaining,failure,isRestarting);
}

@override
String toString() {
    return 'QrPaymentState(stage: $stage, order: $order, config: $config, remaining: $remaining, failure: $failure, isRestarting: $isRestarting)';
}


}

/// @nodoc
abstract mixin class _$QrPaymentStateCopyWith<$Res> implements $QrPaymentStateCopyWith<$Res> {
  factory _$QrPaymentStateCopyWith(_QrPaymentState value, $Res Function(_QrPaymentState) _then) = __$QrPaymentStateCopyWithImpl;
@override @useResult
$Res call({
 QrPaymentStage stage, Order? order, CheckoutConfig? config, Duration remaining, Failure? failure, bool isRestarting
});


@override $OrderCopyWith<$Res>? get order;@override $CheckoutConfigCopyWith<$Res>? get config;

}
/// @nodoc
class __$QrPaymentStateCopyWithImpl<$Res>
    implements _$QrPaymentStateCopyWith<$Res> {
  __$QrPaymentStateCopyWithImpl(this._self, this._then);

  final _QrPaymentState _self;
  final $Res Function(_QrPaymentState) _then;

/// Create a copy of QrPaymentState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? stage = null,Object? order = freezed,Object? config = freezed,Object? remaining = null,Object? failure = freezed,Object? isRestarting = null,}) {
  return _then(_QrPaymentState(
stage: null == stage ? _self.stage : stage // ignore: cast_nullable_to_non_nullable
as QrPaymentStage,order: freezed == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as Order?,config: freezed == config ? _self.config : config // ignore: cast_nullable_to_non_nullable
as CheckoutConfig?,remaining: null == remaining ? _self.remaining : remaining // ignore: cast_nullable_to_non_nullable
as Duration,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,isRestarting: null == isRestarting ? _self.isRestarting : isRestarting // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of QrPaymentState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrderCopyWith<$Res>? get order {
    if (_self.order == null) {
    return null;
  }

  return $OrderCopyWith<$Res>(_self.order!, (value) {
    return _then(_self.copyWith(order: value));
  });
}/// Create a copy of QrPaymentState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CheckoutConfigCopyWith<$Res>? get config {
    if (_self.config == null) {
    return null;
  }

  return $CheckoutConfigCopyWith<$Res>(_self.config!, (value) {
    return _then(_self.copyWith(config: value));
  });
}
}

// dart format on
