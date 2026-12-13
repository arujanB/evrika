// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'checkout_config_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CheckoutConfigDto {

 bool get cashOnDeliveryEnabled; int get qrPollIntervalSec; int get qrTimeoutSec; int get qrAutoPayDelaySec;
/// Create a copy of CheckoutConfigDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CheckoutConfigDtoCopyWith<CheckoutConfigDto> get copyWith => _$CheckoutConfigDtoCopyWithImpl<CheckoutConfigDto>(this as CheckoutConfigDto, _$identity);

  /// Serializes this CheckoutConfigDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CheckoutConfigDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CheckoutConfigDto&&(identical(other.cashOnDeliveryEnabled, _this.cashOnDeliveryEnabled) || other.cashOnDeliveryEnabled == _this.cashOnDeliveryEnabled)&&(identical(other.qrPollIntervalSec, _this.qrPollIntervalSec) || other.qrPollIntervalSec == _this.qrPollIntervalSec)&&(identical(other.qrTimeoutSec, _this.qrTimeoutSec) || other.qrTimeoutSec == _this.qrTimeoutSec)&&(identical(other.qrAutoPayDelaySec, _this.qrAutoPayDelaySec) || other.qrAutoPayDelaySec == _this.qrAutoPayDelaySec));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CheckoutConfigDto;
  return Object.hash(runtimeType,_this.cashOnDeliveryEnabled,_this.qrPollIntervalSec,_this.qrTimeoutSec,_this.qrAutoPayDelaySec);
}

@override
String toString() {
  final _this = this as CheckoutConfigDto;
  return 'CheckoutConfigDto(cashOnDeliveryEnabled: ${_this.cashOnDeliveryEnabled}, qrPollIntervalSec: ${_this.qrPollIntervalSec}, qrTimeoutSec: ${_this.qrTimeoutSec}, qrAutoPayDelaySec: ${_this.qrAutoPayDelaySec})';
}


}

/// @nodoc
abstract mixin class $CheckoutConfigDtoCopyWith<$Res>  {
  factory $CheckoutConfigDtoCopyWith(CheckoutConfigDto value, $Res Function(CheckoutConfigDto) _then) = _$CheckoutConfigDtoCopyWithImpl;
@useResult
$Res call({
 bool cashOnDeliveryEnabled, int qrPollIntervalSec, int qrTimeoutSec, int qrAutoPayDelaySec
});




}
/// @nodoc
class _$CheckoutConfigDtoCopyWithImpl<$Res>
    implements $CheckoutConfigDtoCopyWith<$Res> {
  _$CheckoutConfigDtoCopyWithImpl(this._self, this._then);

  final CheckoutConfigDto _self;
  final $Res Function(CheckoutConfigDto) _then;

/// Create a copy of CheckoutConfigDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? cashOnDeliveryEnabled = null,Object? qrPollIntervalSec = null,Object? qrTimeoutSec = null,Object? qrAutoPayDelaySec = null,}) {
  return _then(CheckoutConfigDto(
cashOnDeliveryEnabled: null == cashOnDeliveryEnabled ? _self.cashOnDeliveryEnabled : cashOnDeliveryEnabled // ignore: cast_nullable_to_non_nullable
as bool,qrPollIntervalSec: null == qrPollIntervalSec ? _self.qrPollIntervalSec : qrPollIntervalSec // ignore: cast_nullable_to_non_nullable
as int,qrTimeoutSec: null == qrTimeoutSec ? _self.qrTimeoutSec : qrTimeoutSec // ignore: cast_nullable_to_non_nullable
as int,qrAutoPayDelaySec: null == qrAutoPayDelaySec ? _self.qrAutoPayDelaySec : qrAutoPayDelaySec // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CheckoutConfigDto].
extension CheckoutConfigDtoPatterns on CheckoutConfigDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CheckoutConfigDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CheckoutConfigDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CheckoutConfigDto value)  $default,){
final _that = this;
switch (_that) {
case _CheckoutConfigDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CheckoutConfigDto value)?  $default,){
final _that = this;
switch (_that) {
case _CheckoutConfigDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool cashOnDeliveryEnabled,  int qrPollIntervalSec,  int qrTimeoutSec,  int qrAutoPayDelaySec)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CheckoutConfigDto() when $default != null:
return $default(_that.cashOnDeliveryEnabled,_that.qrPollIntervalSec,_that.qrTimeoutSec,_that.qrAutoPayDelaySec);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool cashOnDeliveryEnabled,  int qrPollIntervalSec,  int qrTimeoutSec,  int qrAutoPayDelaySec)  $default,) {final _that = this;
switch (_that) {
case _CheckoutConfigDto():
return $default(_that.cashOnDeliveryEnabled,_that.qrPollIntervalSec,_that.qrTimeoutSec,_that.qrAutoPayDelaySec);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool cashOnDeliveryEnabled,  int qrPollIntervalSec,  int qrTimeoutSec,  int qrAutoPayDelaySec)?  $default,) {final _that = this;
switch (_that) {
case _CheckoutConfigDto() when $default != null:
return $default(_that.cashOnDeliveryEnabled,_that.qrPollIntervalSec,_that.qrTimeoutSec,_that.qrAutoPayDelaySec);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CheckoutConfigDto implements CheckoutConfigDto {
  const _CheckoutConfigDto({this.cashOnDeliveryEnabled = false, this.qrPollIntervalSec = 3, this.qrTimeoutSec = 120, this.qrAutoPayDelaySec = 10});
  factory _CheckoutConfigDto.fromJson(Map<String, dynamic> json) => _$CheckoutConfigDtoFromJson(json);

@override@JsonKey() final  bool cashOnDeliveryEnabled;
@override@JsonKey() final  int qrPollIntervalSec;
@override@JsonKey() final  int qrTimeoutSec;
@override@JsonKey() final  int qrAutoPayDelaySec;

/// Create a copy of CheckoutConfigDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CheckoutConfigDtoCopyWith<_CheckoutConfigDto> get copyWith => __$CheckoutConfigDtoCopyWithImpl<_CheckoutConfigDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CheckoutConfigDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CheckoutConfigDto&&(identical(other.cashOnDeliveryEnabled, cashOnDeliveryEnabled) || other.cashOnDeliveryEnabled == cashOnDeliveryEnabled)&&(identical(other.qrPollIntervalSec, qrPollIntervalSec) || other.qrPollIntervalSec == qrPollIntervalSec)&&(identical(other.qrTimeoutSec, qrTimeoutSec) || other.qrTimeoutSec == qrTimeoutSec)&&(identical(other.qrAutoPayDelaySec, qrAutoPayDelaySec) || other.qrAutoPayDelaySec == qrAutoPayDelaySec));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,cashOnDeliveryEnabled,qrPollIntervalSec,qrTimeoutSec,qrAutoPayDelaySec);
}

@override
String toString() {
    return 'CheckoutConfigDto(cashOnDeliveryEnabled: $cashOnDeliveryEnabled, qrPollIntervalSec: $qrPollIntervalSec, qrTimeoutSec: $qrTimeoutSec, qrAutoPayDelaySec: $qrAutoPayDelaySec)';
}


}

/// @nodoc
abstract mixin class _$CheckoutConfigDtoCopyWith<$Res> implements $CheckoutConfigDtoCopyWith<$Res> {
  factory _$CheckoutConfigDtoCopyWith(_CheckoutConfigDto value, $Res Function(_CheckoutConfigDto) _then) = __$CheckoutConfigDtoCopyWithImpl;
@override @useResult
$Res call({
 bool cashOnDeliveryEnabled, int qrPollIntervalSec, int qrTimeoutSec, int qrAutoPayDelaySec
});




}
/// @nodoc
class __$CheckoutConfigDtoCopyWithImpl<$Res>
    implements _$CheckoutConfigDtoCopyWith<$Res> {
  __$CheckoutConfigDtoCopyWithImpl(this._self, this._then);

  final _CheckoutConfigDto _self;
  final $Res Function(_CheckoutConfigDto) _then;

/// Create a copy of CheckoutConfigDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? cashOnDeliveryEnabled = null,Object? qrPollIntervalSec = null,Object? qrTimeoutSec = null,Object? qrAutoPayDelaySec = null,}) {
  return _then(_CheckoutConfigDto(
cashOnDeliveryEnabled: null == cashOnDeliveryEnabled ? _self.cashOnDeliveryEnabled : cashOnDeliveryEnabled // ignore: cast_nullable_to_non_nullable
as bool,qrPollIntervalSec: null == qrPollIntervalSec ? _self.qrPollIntervalSec : qrPollIntervalSec // ignore: cast_nullable_to_non_nullable
as int,qrTimeoutSec: null == qrTimeoutSec ? _self.qrTimeoutSec : qrTimeoutSec // ignore: cast_nullable_to_non_nullable
as int,qrAutoPayDelaySec: null == qrAutoPayDelaySec ? _self.qrAutoPayDelaySec : qrAutoPayDelaySec // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
