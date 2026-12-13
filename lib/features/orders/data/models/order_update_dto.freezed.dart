// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_update_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OrderUpdateDto {

 String? get paymentStatus; String? get status; List<ShipmentDto>? get shipments;
/// Create a copy of OrderUpdateDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderUpdateDtoCopyWith<OrderUpdateDto> get copyWith => _$OrderUpdateDtoCopyWithImpl<OrderUpdateDto>(this as OrderUpdateDto, _$identity);

  /// Serializes this OrderUpdateDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OrderUpdateDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderUpdateDto&&(identical(other.paymentStatus, _this.paymentStatus) || other.paymentStatus == _this.paymentStatus)&&(identical(other.status, _this.status) || other.status == _this.status)&&const DeepCollectionEquality().equals(other.shipments, _this.shipments));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OrderUpdateDto;
  return Object.hash(runtimeType,_this.paymentStatus,_this.status,const DeepCollectionEquality().hash(_this.shipments));
}

@override
String toString() {
  final _this = this as OrderUpdateDto;
  return 'OrderUpdateDto(paymentStatus: ${_this.paymentStatus}, status: ${_this.status}, shipments: ${_this.shipments})';
}


}

/// @nodoc
abstract mixin class $OrderUpdateDtoCopyWith<$Res>  {
  factory $OrderUpdateDtoCopyWith(OrderUpdateDto value, $Res Function(OrderUpdateDto) _then) = _$OrderUpdateDtoCopyWithImpl;
@useResult
$Res call({
 String? paymentStatus, String? status, List<ShipmentDto>? shipments
});




}
/// @nodoc
class _$OrderUpdateDtoCopyWithImpl<$Res>
    implements $OrderUpdateDtoCopyWith<$Res> {
  _$OrderUpdateDtoCopyWithImpl(this._self, this._then);

  final OrderUpdateDto _self;
  final $Res Function(OrderUpdateDto) _then;

/// Create a copy of OrderUpdateDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? paymentStatus = freezed,Object? status = freezed,Object? shipments = freezed,}) {
  return _then(OrderUpdateDto(
paymentStatus: freezed == paymentStatus ? _self.paymentStatus : paymentStatus // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,shipments: freezed == shipments ? _self.shipments : shipments // ignore: cast_nullable_to_non_nullable
as List<ShipmentDto>?,
  ));
}

}


/// Adds pattern-matching-related methods to [OrderUpdateDto].
extension OrderUpdateDtoPatterns on OrderUpdateDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderUpdateDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderUpdateDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderUpdateDto value)  $default,){
final _that = this;
switch (_that) {
case _OrderUpdateDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderUpdateDto value)?  $default,){
final _that = this;
switch (_that) {
case _OrderUpdateDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? paymentStatus,  String? status,  List<ShipmentDto>? shipments)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderUpdateDto() when $default != null:
return $default(_that.paymentStatus,_that.status,_that.shipments);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? paymentStatus,  String? status,  List<ShipmentDto>? shipments)  $default,) {final _that = this;
switch (_that) {
case _OrderUpdateDto():
return $default(_that.paymentStatus,_that.status,_that.shipments);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? paymentStatus,  String? status,  List<ShipmentDto>? shipments)?  $default,) {final _that = this;
switch (_that) {
case _OrderUpdateDto() when $default != null:
return $default(_that.paymentStatus,_that.status,_that.shipments);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(includeIfNull: false, explicitToJson: true)
class _OrderUpdateDto implements OrderUpdateDto {
  const _OrderUpdateDto({this.paymentStatus, this.status,  List<ShipmentDto>? shipments}): _shipments = shipments;
  factory _OrderUpdateDto.fromJson(Map<String, dynamic> json) => _$OrderUpdateDtoFromJson(json);

@override final  String? paymentStatus;
@override final  String? status;
 final  List<ShipmentDto>? _shipments;
@override List<ShipmentDto>? get shipments {
  final value = _shipments;
  if (value == null) return null;
  if (_shipments is EqualUnmodifiableListView) return _shipments;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of OrderUpdateDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderUpdateDtoCopyWith<_OrderUpdateDto> get copyWith => __$OrderUpdateDtoCopyWithImpl<_OrderUpdateDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrderUpdateDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderUpdateDto&&(identical(other.paymentStatus, paymentStatus) || other.paymentStatus == paymentStatus)&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.shipments, _shipments));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,paymentStatus,status,const DeepCollectionEquality().hash(_shipments));
}

@override
String toString() {
    return 'OrderUpdateDto(paymentStatus: $paymentStatus, status: $status, shipments: $shipments)';
}


}

/// @nodoc
abstract mixin class _$OrderUpdateDtoCopyWith<$Res> implements $OrderUpdateDtoCopyWith<$Res> {
  factory _$OrderUpdateDtoCopyWith(_OrderUpdateDto value, $Res Function(_OrderUpdateDto) _then) = __$OrderUpdateDtoCopyWithImpl;
@override @useResult
$Res call({
 String? paymentStatus, String? status, List<ShipmentDto>? shipments
});




}
/// @nodoc
class __$OrderUpdateDtoCopyWithImpl<$Res>
    implements _$OrderUpdateDtoCopyWith<$Res> {
  __$OrderUpdateDtoCopyWithImpl(this._self, this._then);

  final _OrderUpdateDto _self;
  final $Res Function(_OrderUpdateDto) _then;

/// Create a copy of OrderUpdateDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? paymentStatus = freezed,Object? status = freezed,Object? shipments = freezed,}) {
  return _then(_OrderUpdateDto(
paymentStatus: freezed == paymentStatus ? _self.paymentStatus : paymentStatus // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,shipments: freezed == shipments ? _self._shipments : shipments // ignore: cast_nullable_to_non_nullable
as List<ShipmentDto>?,
  ));
}


}

// dart format on
