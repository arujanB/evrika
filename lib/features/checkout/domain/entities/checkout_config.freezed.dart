// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'checkout_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CheckoutConfig {

/// Показывать ли «Оплата при получении».
 bool get cashOnDeliveryEnabled;/// Как часто экран QR спрашивает статус заказа.
 Duration get qrPollInterval;/// Сколько действует QR-код.
 Duration get qrTimeout;/// Через сколько «банк» сам оплатит QR (имитация).
 Duration get qrAutoPayDelay;
/// Create a copy of CheckoutConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CheckoutConfigCopyWith<CheckoutConfig> get copyWith => _$CheckoutConfigCopyWithImpl<CheckoutConfig>(this as CheckoutConfig, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CheckoutConfig;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CheckoutConfig&&(identical(other.cashOnDeliveryEnabled, _this.cashOnDeliveryEnabled) || other.cashOnDeliveryEnabled == _this.cashOnDeliveryEnabled)&&(identical(other.qrPollInterval, _this.qrPollInterval) || other.qrPollInterval == _this.qrPollInterval)&&(identical(other.qrTimeout, _this.qrTimeout) || other.qrTimeout == _this.qrTimeout)&&(identical(other.qrAutoPayDelay, _this.qrAutoPayDelay) || other.qrAutoPayDelay == _this.qrAutoPayDelay));
}


@override
int get hashCode {
  final _this = this as CheckoutConfig;
  return Object.hash(runtimeType,_this.cashOnDeliveryEnabled,_this.qrPollInterval,_this.qrTimeout,_this.qrAutoPayDelay);
}

@override
String toString() {
  final _this = this as CheckoutConfig;
  return 'CheckoutConfig(cashOnDeliveryEnabled: ${_this.cashOnDeliveryEnabled}, qrPollInterval: ${_this.qrPollInterval}, qrTimeout: ${_this.qrTimeout}, qrAutoPayDelay: ${_this.qrAutoPayDelay})';
}


}

/// @nodoc
abstract mixin class $CheckoutConfigCopyWith<$Res>  {
  factory $CheckoutConfigCopyWith(CheckoutConfig value, $Res Function(CheckoutConfig) _then) = _$CheckoutConfigCopyWithImpl;
@useResult
$Res call({
 bool cashOnDeliveryEnabled, Duration qrPollInterval, Duration qrTimeout, Duration qrAutoPayDelay
});




}
/// @nodoc
class _$CheckoutConfigCopyWithImpl<$Res>
    implements $CheckoutConfigCopyWith<$Res> {
  _$CheckoutConfigCopyWithImpl(this._self, this._then);

  final CheckoutConfig _self;
  final $Res Function(CheckoutConfig) _then;

/// Create a copy of CheckoutConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? cashOnDeliveryEnabled = null,Object? qrPollInterval = null,Object? qrTimeout = null,Object? qrAutoPayDelay = null,}) {
  return _then(CheckoutConfig(
cashOnDeliveryEnabled: null == cashOnDeliveryEnabled ? _self.cashOnDeliveryEnabled : cashOnDeliveryEnabled // ignore: cast_nullable_to_non_nullable
as bool,qrPollInterval: null == qrPollInterval ? _self.qrPollInterval : qrPollInterval // ignore: cast_nullable_to_non_nullable
as Duration,qrTimeout: null == qrTimeout ? _self.qrTimeout : qrTimeout // ignore: cast_nullable_to_non_nullable
as Duration,qrAutoPayDelay: null == qrAutoPayDelay ? _self.qrAutoPayDelay : qrAutoPayDelay // ignore: cast_nullable_to_non_nullable
as Duration,
  ));
}

}


/// Adds pattern-matching-related methods to [CheckoutConfig].
extension CheckoutConfigPatterns on CheckoutConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CheckoutConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CheckoutConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CheckoutConfig value)  $default,){
final _that = this;
switch (_that) {
case _CheckoutConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CheckoutConfig value)?  $default,){
final _that = this;
switch (_that) {
case _CheckoutConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool cashOnDeliveryEnabled,  Duration qrPollInterval,  Duration qrTimeout,  Duration qrAutoPayDelay)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CheckoutConfig() when $default != null:
return $default(_that.cashOnDeliveryEnabled,_that.qrPollInterval,_that.qrTimeout,_that.qrAutoPayDelay);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool cashOnDeliveryEnabled,  Duration qrPollInterval,  Duration qrTimeout,  Duration qrAutoPayDelay)  $default,) {final _that = this;
switch (_that) {
case _CheckoutConfig():
return $default(_that.cashOnDeliveryEnabled,_that.qrPollInterval,_that.qrTimeout,_that.qrAutoPayDelay);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool cashOnDeliveryEnabled,  Duration qrPollInterval,  Duration qrTimeout,  Duration qrAutoPayDelay)?  $default,) {final _that = this;
switch (_that) {
case _CheckoutConfig() when $default != null:
return $default(_that.cashOnDeliveryEnabled,_that.qrPollInterval,_that.qrTimeout,_that.qrAutoPayDelay);case _:
  return null;

}
}

}

/// @nodoc


class _CheckoutConfig implements CheckoutConfig {
  const _CheckoutConfig({this.cashOnDeliveryEnabled = false, this.qrPollInterval = const Duration(seconds: 3), this.qrTimeout = const Duration(seconds: 120), this.qrAutoPayDelay = const Duration(seconds: 10)});
  

/// Показывать ли «Оплата при получении».
@override@JsonKey() final  bool cashOnDeliveryEnabled;
/// Как часто экран QR спрашивает статус заказа.
@override@JsonKey() final  Duration qrPollInterval;
/// Сколько действует QR-код.
@override@JsonKey() final  Duration qrTimeout;
/// Через сколько «банк» сам оплатит QR (имитация).
@override@JsonKey() final  Duration qrAutoPayDelay;

/// Create a copy of CheckoutConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CheckoutConfigCopyWith<_CheckoutConfig> get copyWith => __$CheckoutConfigCopyWithImpl<_CheckoutConfig>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CheckoutConfig&&(identical(other.cashOnDeliveryEnabled, cashOnDeliveryEnabled) || other.cashOnDeliveryEnabled == cashOnDeliveryEnabled)&&(identical(other.qrPollInterval, qrPollInterval) || other.qrPollInterval == qrPollInterval)&&(identical(other.qrTimeout, qrTimeout) || other.qrTimeout == qrTimeout)&&(identical(other.qrAutoPayDelay, qrAutoPayDelay) || other.qrAutoPayDelay == qrAutoPayDelay));
}


@override
int get hashCode {
    return Object.hash(runtimeType,cashOnDeliveryEnabled,qrPollInterval,qrTimeout,qrAutoPayDelay);
}

@override
String toString() {
    return 'CheckoutConfig(cashOnDeliveryEnabled: $cashOnDeliveryEnabled, qrPollInterval: $qrPollInterval, qrTimeout: $qrTimeout, qrAutoPayDelay: $qrAutoPayDelay)';
}


}

/// @nodoc
abstract mixin class _$CheckoutConfigCopyWith<$Res> implements $CheckoutConfigCopyWith<$Res> {
  factory _$CheckoutConfigCopyWith(_CheckoutConfig value, $Res Function(_CheckoutConfig) _then) = __$CheckoutConfigCopyWithImpl;
@override @useResult
$Res call({
 bool cashOnDeliveryEnabled, Duration qrPollInterval, Duration qrTimeout, Duration qrAutoPayDelay
});




}
/// @nodoc
class __$CheckoutConfigCopyWithImpl<$Res>
    implements _$CheckoutConfigCopyWith<$Res> {
  __$CheckoutConfigCopyWithImpl(this._self, this._then);

  final _CheckoutConfig _self;
  final $Res Function(_CheckoutConfig) _then;

/// Create a copy of CheckoutConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? cashOnDeliveryEnabled = null,Object? qrPollInterval = null,Object? qrTimeout = null,Object? qrAutoPayDelay = null,}) {
  return _then(_CheckoutConfig(
cashOnDeliveryEnabled: null == cashOnDeliveryEnabled ? _self.cashOnDeliveryEnabled : cashOnDeliveryEnabled // ignore: cast_nullable_to_non_nullable
as bool,qrPollInterval: null == qrPollInterval ? _self.qrPollInterval : qrPollInterval // ignore: cast_nullable_to_non_nullable
as Duration,qrTimeout: null == qrTimeout ? _self.qrTimeout : qrTimeout // ignore: cast_nullable_to_non_nullable
as Duration,qrAutoPayDelay: null == qrAutoPayDelay ? _self.qrAutoPayDelay : qrAutoPayDelay // ignore: cast_nullable_to_non_nullable
as Duration,
  ));
}


}

// dart format on
