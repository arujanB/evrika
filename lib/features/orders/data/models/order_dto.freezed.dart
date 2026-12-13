// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OrderDto {

 String? get id; int get userId; DateTime get createdAt; String get status; String get paymentMethod; String get paymentStatus; String get deliveryType; int? get storeId; String? get storeAddress; String? get address; int get total; List<ShipmentDto> get shipments;
/// Create a copy of OrderDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderDtoCopyWith<OrderDto> get copyWith => _$OrderDtoCopyWithImpl<OrderDto>(this as OrderDto, _$identity);

  /// Serializes this OrderDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OrderDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.paymentMethod, _this.paymentMethod) || other.paymentMethod == _this.paymentMethod)&&(identical(other.paymentStatus, _this.paymentStatus) || other.paymentStatus == _this.paymentStatus)&&(identical(other.deliveryType, _this.deliveryType) || other.deliveryType == _this.deliveryType)&&(identical(other.storeId, _this.storeId) || other.storeId == _this.storeId)&&(identical(other.storeAddress, _this.storeAddress) || other.storeAddress == _this.storeAddress)&&(identical(other.address, _this.address) || other.address == _this.address)&&(identical(other.total, _this.total) || other.total == _this.total)&&const DeepCollectionEquality().equals(other.shipments, _this.shipments));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OrderDto;
  return Object.hash(runtimeType,_this.id,_this.userId,_this.createdAt,_this.status,_this.paymentMethod,_this.paymentStatus,_this.deliveryType,_this.storeId,_this.storeAddress,_this.address,_this.total,const DeepCollectionEquality().hash(_this.shipments));
}

@override
String toString() {
  final _this = this as OrderDto;
  return 'OrderDto(id: ${_this.id}, userId: ${_this.userId}, createdAt: ${_this.createdAt}, status: ${_this.status}, paymentMethod: ${_this.paymentMethod}, paymentStatus: ${_this.paymentStatus}, deliveryType: ${_this.deliveryType}, storeId: ${_this.storeId}, storeAddress: ${_this.storeAddress}, address: ${_this.address}, total: ${_this.total}, shipments: ${_this.shipments})';
}


}

/// @nodoc
abstract mixin class $OrderDtoCopyWith<$Res>  {
  factory $OrderDtoCopyWith(OrderDto value, $Res Function(OrderDto) _then) = _$OrderDtoCopyWithImpl;
@useResult
$Res call({
 String? id, int userId, DateTime createdAt, String status, String paymentMethod, String paymentStatus, String deliveryType, int? storeId, String? storeAddress, String? address, int total, List<ShipmentDto> shipments
});




}
/// @nodoc
class _$OrderDtoCopyWithImpl<$Res>
    implements $OrderDtoCopyWith<$Res> {
  _$OrderDtoCopyWithImpl(this._self, this._then);

  final OrderDto _self;
  final $Res Function(OrderDto) _then;

/// Create a copy of OrderDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? userId = null,Object? createdAt = null,Object? status = null,Object? paymentMethod = null,Object? paymentStatus = null,Object? deliveryType = null,Object? storeId = freezed,Object? storeAddress = freezed,Object? address = freezed,Object? total = null,Object? shipments = null,}) {
  return _then(OrderDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,paymentMethod: null == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as String,paymentStatus: null == paymentStatus ? _self.paymentStatus : paymentStatus // ignore: cast_nullable_to_non_nullable
as String,deliveryType: null == deliveryType ? _self.deliveryType : deliveryType // ignore: cast_nullable_to_non_nullable
as String,storeId: freezed == storeId ? _self.storeId : storeId // ignore: cast_nullable_to_non_nullable
as int?,storeAddress: freezed == storeAddress ? _self.storeAddress : storeAddress // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,shipments: null == shipments ? _self.shipments : shipments // ignore: cast_nullable_to_non_nullable
as List<ShipmentDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [OrderDto].
extension OrderDtoPatterns on OrderDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderDto value)  $default,){
final _that = this;
switch (_that) {
case _OrderDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderDto value)?  $default,){
final _that = this;
switch (_that) {
case _OrderDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? id,  int userId,  DateTime createdAt,  String status,  String paymentMethod,  String paymentStatus,  String deliveryType,  int? storeId,  String? storeAddress,  String? address,  int total,  List<ShipmentDto> shipments)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderDto() when $default != null:
return $default(_that.id,_that.userId,_that.createdAt,_that.status,_that.paymentMethod,_that.paymentStatus,_that.deliveryType,_that.storeId,_that.storeAddress,_that.address,_that.total,_that.shipments);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? id,  int userId,  DateTime createdAt,  String status,  String paymentMethod,  String paymentStatus,  String deliveryType,  int? storeId,  String? storeAddress,  String? address,  int total,  List<ShipmentDto> shipments)  $default,) {final _that = this;
switch (_that) {
case _OrderDto():
return $default(_that.id,_that.userId,_that.createdAt,_that.status,_that.paymentMethod,_that.paymentStatus,_that.deliveryType,_that.storeId,_that.storeAddress,_that.address,_that.total,_that.shipments);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? id,  int userId,  DateTime createdAt,  String status,  String paymentMethod,  String paymentStatus,  String deliveryType,  int? storeId,  String? storeAddress,  String? address,  int total,  List<ShipmentDto> shipments)?  $default,) {final _that = this;
switch (_that) {
case _OrderDto() when $default != null:
return $default(_that.id,_that.userId,_that.createdAt,_that.status,_that.paymentMethod,_that.paymentStatus,_that.deliveryType,_that.storeId,_that.storeAddress,_that.address,_that.total,_that.shipments);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class _OrderDto implements OrderDto {
  const _OrderDto({this.id, required this.userId, required this.createdAt, required this.status, required this.paymentMethod, required this.paymentStatus, required this.deliveryType, this.storeId, this.storeAddress, this.address, required this.total,  List<ShipmentDto> shipments = const <ShipmentDto>[]}): _shipments = shipments;
  factory _OrderDto.fromJson(Map<String, dynamic> json) => _$OrderDtoFromJson(json);

@override final  String? id;
@override final  int userId;
@override final  DateTime createdAt;
@override final  String status;
@override final  String paymentMethod;
@override final  String paymentStatus;
@override final  String deliveryType;
@override final  int? storeId;
@override final  String? storeAddress;
@override final  String? address;
@override final  int total;
 final  List<ShipmentDto> _shipments;
@override@JsonKey() List<ShipmentDto> get shipments {
  if (_shipments is EqualUnmodifiableListView) return _shipments;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_shipments);
}


/// Create a copy of OrderDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderDtoCopyWith<_OrderDto> get copyWith => __$OrderDtoCopyWithImpl<_OrderDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrderDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderDto&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.status, status) || other.status == status)&&(identical(other.paymentMethod, paymentMethod) || other.paymentMethod == paymentMethod)&&(identical(other.paymentStatus, paymentStatus) || other.paymentStatus == paymentStatus)&&(identical(other.deliveryType, deliveryType) || other.deliveryType == deliveryType)&&(identical(other.storeId, storeId) || other.storeId == storeId)&&(identical(other.storeAddress, storeAddress) || other.storeAddress == storeAddress)&&(identical(other.address, address) || other.address == address)&&(identical(other.total, total) || other.total == total)&&const DeepCollectionEquality().equals(other.shipments, _shipments));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,userId,createdAt,status,paymentMethod,paymentStatus,deliveryType,storeId,storeAddress,address,total,const DeepCollectionEquality().hash(_shipments));
}

@override
String toString() {
    return 'OrderDto(id: $id, userId: $userId, createdAt: $createdAt, status: $status, paymentMethod: $paymentMethod, paymentStatus: $paymentStatus, deliveryType: $deliveryType, storeId: $storeId, storeAddress: $storeAddress, address: $address, total: $total, shipments: $shipments)';
}


}

/// @nodoc
abstract mixin class _$OrderDtoCopyWith<$Res> implements $OrderDtoCopyWith<$Res> {
  factory _$OrderDtoCopyWith(_OrderDto value, $Res Function(_OrderDto) _then) = __$OrderDtoCopyWithImpl;
@override @useResult
$Res call({
 String? id, int userId, DateTime createdAt, String status, String paymentMethod, String paymentStatus, String deliveryType, int? storeId, String? storeAddress, String? address, int total, List<ShipmentDto> shipments
});




}
/// @nodoc
class __$OrderDtoCopyWithImpl<$Res>
    implements _$OrderDtoCopyWith<$Res> {
  __$OrderDtoCopyWithImpl(this._self, this._then);

  final _OrderDto _self;
  final $Res Function(_OrderDto) _then;

/// Create a copy of OrderDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? userId = null,Object? createdAt = null,Object? status = null,Object? paymentMethod = null,Object? paymentStatus = null,Object? deliveryType = null,Object? storeId = freezed,Object? storeAddress = freezed,Object? address = freezed,Object? total = null,Object? shipments = null,}) {
  return _then(_OrderDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,paymentMethod: null == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as String,paymentStatus: null == paymentStatus ? _self.paymentStatus : paymentStatus // ignore: cast_nullable_to_non_nullable
as String,deliveryType: null == deliveryType ? _self.deliveryType : deliveryType // ignore: cast_nullable_to_non_nullable
as String,storeId: freezed == storeId ? _self.storeId : storeId // ignore: cast_nullable_to_non_nullable
as int?,storeAddress: freezed == storeAddress ? _self.storeAddress : storeAddress // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,shipments: null == shipments ? _self._shipments : shipments // ignore: cast_nullable_to_non_nullable
as List<ShipmentDto>,
  ));
}


}


/// @nodoc
mixin _$ShipmentDto {

 String get id; String get dcId; String get status; List<OrderItemDto> get items; List<ShipmentHistoryDto> get history;
/// Create a copy of ShipmentDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShipmentDtoCopyWith<ShipmentDto> get copyWith => _$ShipmentDtoCopyWithImpl<ShipmentDto>(this as ShipmentDto, _$identity);

  /// Serializes this ShipmentDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ShipmentDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShipmentDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.dcId, _this.dcId) || other.dcId == _this.dcId)&&(identical(other.status, _this.status) || other.status == _this.status)&&const DeepCollectionEquality().equals(other.items, _this.items)&&const DeepCollectionEquality().equals(other.history, _this.history));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ShipmentDto;
  return Object.hash(runtimeType,_this.id,_this.dcId,_this.status,const DeepCollectionEquality().hash(_this.items),const DeepCollectionEquality().hash(_this.history));
}

@override
String toString() {
  final _this = this as ShipmentDto;
  return 'ShipmentDto(id: ${_this.id}, dcId: ${_this.dcId}, status: ${_this.status}, items: ${_this.items}, history: ${_this.history})';
}


}

/// @nodoc
abstract mixin class $ShipmentDtoCopyWith<$Res>  {
  factory $ShipmentDtoCopyWith(ShipmentDto value, $Res Function(ShipmentDto) _then) = _$ShipmentDtoCopyWithImpl;
@useResult
$Res call({
 String id, String dcId, String status, List<OrderItemDto> items, List<ShipmentHistoryDto> history
});




}
/// @nodoc
class _$ShipmentDtoCopyWithImpl<$Res>
    implements $ShipmentDtoCopyWith<$Res> {
  _$ShipmentDtoCopyWithImpl(this._self, this._then);

  final ShipmentDto _self;
  final $Res Function(ShipmentDto) _then;

/// Create a copy of ShipmentDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? dcId = null,Object? status = null,Object? items = null,Object? history = null,}) {
  return _then(ShipmentDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,dcId: null == dcId ? _self.dcId : dcId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<OrderItemDto>,history: null == history ? _self.history : history // ignore: cast_nullable_to_non_nullable
as List<ShipmentHistoryDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [ShipmentDto].
extension ShipmentDtoPatterns on ShipmentDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShipmentDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShipmentDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShipmentDto value)  $default,){
final _that = this;
switch (_that) {
case _ShipmentDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShipmentDto value)?  $default,){
final _that = this;
switch (_that) {
case _ShipmentDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String dcId,  String status,  List<OrderItemDto> items,  List<ShipmentHistoryDto> history)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShipmentDto() when $default != null:
return $default(_that.id,_that.dcId,_that.status,_that.items,_that.history);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String dcId,  String status,  List<OrderItemDto> items,  List<ShipmentHistoryDto> history)  $default,) {final _that = this;
switch (_that) {
case _ShipmentDto():
return $default(_that.id,_that.dcId,_that.status,_that.items,_that.history);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String dcId,  String status,  List<OrderItemDto> items,  List<ShipmentHistoryDto> history)?  $default,) {final _that = this;
switch (_that) {
case _ShipmentDto() when $default != null:
return $default(_that.id,_that.dcId,_that.status,_that.items,_that.history);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _ShipmentDto implements ShipmentDto {
  const _ShipmentDto({required this.id, required this.dcId, required this.status,  List<OrderItemDto> items = const <OrderItemDto>[],  List<ShipmentHistoryDto> history = const <ShipmentHistoryDto>[]}): _items = items,_history = history;
  factory _ShipmentDto.fromJson(Map<String, dynamic> json) => _$ShipmentDtoFromJson(json);

@override final  String id;
@override final  String dcId;
@override final  String status;
 final  List<OrderItemDto> _items;
@override@JsonKey() List<OrderItemDto> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

 final  List<ShipmentHistoryDto> _history;
@override@JsonKey() List<ShipmentHistoryDto> get history {
  if (_history is EqualUnmodifiableListView) return _history;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_history);
}


/// Create a copy of ShipmentDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShipmentDtoCopyWith<_ShipmentDto> get copyWith => __$ShipmentDtoCopyWithImpl<_ShipmentDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ShipmentDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShipmentDto&&(identical(other.id, id) || other.id == id)&&(identical(other.dcId, dcId) || other.dcId == dcId)&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.items, _items)&&const DeepCollectionEquality().equals(other.history, _history));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,dcId,status,const DeepCollectionEquality().hash(_items),const DeepCollectionEquality().hash(_history));
}

@override
String toString() {
    return 'ShipmentDto(id: $id, dcId: $dcId, status: $status, items: $items, history: $history)';
}


}

/// @nodoc
abstract mixin class _$ShipmentDtoCopyWith<$Res> implements $ShipmentDtoCopyWith<$Res> {
  factory _$ShipmentDtoCopyWith(_ShipmentDto value, $Res Function(_ShipmentDto) _then) = __$ShipmentDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String dcId, String status, List<OrderItemDto> items, List<ShipmentHistoryDto> history
});




}
/// @nodoc
class __$ShipmentDtoCopyWithImpl<$Res>
    implements _$ShipmentDtoCopyWith<$Res> {
  __$ShipmentDtoCopyWithImpl(this._self, this._then);

  final _ShipmentDto _self;
  final $Res Function(_ShipmentDto) _then;

/// Create a copy of ShipmentDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? dcId = null,Object? status = null,Object? items = null,Object? history = null,}) {
  return _then(_ShipmentDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,dcId: null == dcId ? _self.dcId : dcId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<OrderItemDto>,history: null == history ? _self._history : history // ignore: cast_nullable_to_non_nullable
as List<ShipmentHistoryDto>,
  ));
}


}


/// @nodoc
mixin _$OrderItemDto {

 int get productId; String get title; int get price; int get qty; String? get imageUrl;
/// Create a copy of OrderItemDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderItemDtoCopyWith<OrderItemDto> get copyWith => _$OrderItemDtoCopyWithImpl<OrderItemDto>(this as OrderItemDto, _$identity);

  /// Serializes this OrderItemDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OrderItemDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderItemDto&&(identical(other.productId, _this.productId) || other.productId == _this.productId)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.qty, _this.qty) || other.qty == _this.qty)&&(identical(other.imageUrl, _this.imageUrl) || other.imageUrl == _this.imageUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OrderItemDto;
  return Object.hash(runtimeType,_this.productId,_this.title,_this.price,_this.qty,_this.imageUrl);
}

@override
String toString() {
  final _this = this as OrderItemDto;
  return 'OrderItemDto(productId: ${_this.productId}, title: ${_this.title}, price: ${_this.price}, qty: ${_this.qty}, imageUrl: ${_this.imageUrl})';
}


}

/// @nodoc
abstract mixin class $OrderItemDtoCopyWith<$Res>  {
  factory $OrderItemDtoCopyWith(OrderItemDto value, $Res Function(OrderItemDto) _then) = _$OrderItemDtoCopyWithImpl;
@useResult
$Res call({
 int productId, String title, int price, int qty, String? imageUrl
});




}
/// @nodoc
class _$OrderItemDtoCopyWithImpl<$Res>
    implements $OrderItemDtoCopyWith<$Res> {
  _$OrderItemDtoCopyWithImpl(this._self, this._then);

  final OrderItemDto _self;
  final $Res Function(OrderItemDto) _then;

/// Create a copy of OrderItemDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? productId = null,Object? title = null,Object? price = null,Object? qty = null,Object? imageUrl = freezed,}) {
  return _then(OrderItemDto(
productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as int,qty: null == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as int,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [OrderItemDto].
extension OrderItemDtoPatterns on OrderItemDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderItemDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderItemDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderItemDto value)  $default,){
final _that = this;
switch (_that) {
case _OrderItemDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderItemDto value)?  $default,){
final _that = this;
switch (_that) {
case _OrderItemDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int productId,  String title,  int price,  int qty,  String? imageUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderItemDto() when $default != null:
return $default(_that.productId,_that.title,_that.price,_that.qty,_that.imageUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int productId,  String title,  int price,  int qty,  String? imageUrl)  $default,) {final _that = this;
switch (_that) {
case _OrderItemDto():
return $default(_that.productId,_that.title,_that.price,_that.qty,_that.imageUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int productId,  String title,  int price,  int qty,  String? imageUrl)?  $default,) {final _that = this;
switch (_that) {
case _OrderItemDto() when $default != null:
return $default(_that.productId,_that.title,_that.price,_that.qty,_that.imageUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OrderItemDto implements OrderItemDto {
  const _OrderItemDto({required this.productId, this.title = '', required this.price, required this.qty, this.imageUrl});
  factory _OrderItemDto.fromJson(Map<String, dynamic> json) => _$OrderItemDtoFromJson(json);

@override final  int productId;
@override@JsonKey() final  String title;
@override final  int price;
@override final  int qty;
@override final  String? imageUrl;

/// Create a copy of OrderItemDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderItemDtoCopyWith<_OrderItemDto> get copyWith => __$OrderItemDtoCopyWithImpl<_OrderItemDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrderItemDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderItemDto&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.title, title) || other.title == title)&&(identical(other.price, price) || other.price == price)&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,productId,title,price,qty,imageUrl);
}

@override
String toString() {
    return 'OrderItemDto(productId: $productId, title: $title, price: $price, qty: $qty, imageUrl: $imageUrl)';
}


}

/// @nodoc
abstract mixin class _$OrderItemDtoCopyWith<$Res> implements $OrderItemDtoCopyWith<$Res> {
  factory _$OrderItemDtoCopyWith(_OrderItemDto value, $Res Function(_OrderItemDto) _then) = __$OrderItemDtoCopyWithImpl;
@override @useResult
$Res call({
 int productId, String title, int price, int qty, String? imageUrl
});




}
/// @nodoc
class __$OrderItemDtoCopyWithImpl<$Res>
    implements _$OrderItemDtoCopyWith<$Res> {
  __$OrderItemDtoCopyWithImpl(this._self, this._then);

  final _OrderItemDto _self;
  final $Res Function(_OrderItemDto) _then;

/// Create a copy of OrderItemDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? productId = null,Object? title = null,Object? price = null,Object? qty = null,Object? imageUrl = freezed,}) {
  return _then(_OrderItemDto(
productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as int,qty: null == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as int,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ShipmentHistoryDto {

 String get status; DateTime get at; Map<String, dynamic> get data;
/// Create a copy of ShipmentHistoryDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShipmentHistoryDtoCopyWith<ShipmentHistoryDto> get copyWith => _$ShipmentHistoryDtoCopyWithImpl<ShipmentHistoryDto>(this as ShipmentHistoryDto, _$identity);

  /// Serializes this ShipmentHistoryDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ShipmentHistoryDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShipmentHistoryDto&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.at, _this.at) || other.at == _this.at)&&const DeepCollectionEquality().equals(other.data, _this.data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ShipmentHistoryDto;
  return Object.hash(runtimeType,_this.status,_this.at,const DeepCollectionEquality().hash(_this.data));
}

@override
String toString() {
  final _this = this as ShipmentHistoryDto;
  return 'ShipmentHistoryDto(status: ${_this.status}, at: ${_this.at}, data: ${_this.data})';
}


}

/// @nodoc
abstract mixin class $ShipmentHistoryDtoCopyWith<$Res>  {
  factory $ShipmentHistoryDtoCopyWith(ShipmentHistoryDto value, $Res Function(ShipmentHistoryDto) _then) = _$ShipmentHistoryDtoCopyWithImpl;
@useResult
$Res call({
 String status, DateTime at, Map<String, dynamic> data
});




}
/// @nodoc
class _$ShipmentHistoryDtoCopyWithImpl<$Res>
    implements $ShipmentHistoryDtoCopyWith<$Res> {
  _$ShipmentHistoryDtoCopyWithImpl(this._self, this._then);

  final ShipmentHistoryDto _self;
  final $Res Function(ShipmentHistoryDto) _then;

/// Create a copy of ShipmentHistoryDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? at = null,Object? data = null,}) {
  return _then(ShipmentHistoryDto(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,at: null == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as DateTime,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [ShipmentHistoryDto].
extension ShipmentHistoryDtoPatterns on ShipmentHistoryDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShipmentHistoryDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShipmentHistoryDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShipmentHistoryDto value)  $default,){
final _that = this;
switch (_that) {
case _ShipmentHistoryDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShipmentHistoryDto value)?  $default,){
final _that = this;
switch (_that) {
case _ShipmentHistoryDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String status,  DateTime at,  Map<String, dynamic> data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShipmentHistoryDto() when $default != null:
return $default(_that.status,_that.at,_that.data);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String status,  DateTime at,  Map<String, dynamic> data)  $default,) {final _that = this;
switch (_that) {
case _ShipmentHistoryDto():
return $default(_that.status,_that.at,_that.data);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String status,  DateTime at,  Map<String, dynamic> data)?  $default,) {final _that = this;
switch (_that) {
case _ShipmentHistoryDto() when $default != null:
return $default(_that.status,_that.at,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ShipmentHistoryDto implements ShipmentHistoryDto {
  const _ShipmentHistoryDto({required this.status, required this.at,  Map<String, dynamic> data = const <String, dynamic>{}}): _data = data;
  factory _ShipmentHistoryDto.fromJson(Map<String, dynamic> json) => _$ShipmentHistoryDtoFromJson(json);

@override final  String status;
@override final  DateTime at;
 final  Map<String, dynamic> _data;
@override@JsonKey() Map<String, dynamic> get data {
  if (_data is EqualUnmodifiableMapView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_data);
}


/// Create a copy of ShipmentHistoryDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShipmentHistoryDtoCopyWith<_ShipmentHistoryDto> get copyWith => __$ShipmentHistoryDtoCopyWithImpl<_ShipmentHistoryDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ShipmentHistoryDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShipmentHistoryDto&&(identical(other.status, status) || other.status == status)&&(identical(other.at, at) || other.at == at)&&const DeepCollectionEquality().equals(other.data, _data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,status,at,const DeepCollectionEquality().hash(_data));
}

@override
String toString() {
    return 'ShipmentHistoryDto(status: $status, at: $at, data: $data)';
}


}

/// @nodoc
abstract mixin class _$ShipmentHistoryDtoCopyWith<$Res> implements $ShipmentHistoryDtoCopyWith<$Res> {
  factory _$ShipmentHistoryDtoCopyWith(_ShipmentHistoryDto value, $Res Function(_ShipmentHistoryDto) _then) = __$ShipmentHistoryDtoCopyWithImpl;
@override @useResult
$Res call({
 String status, DateTime at, Map<String, dynamic> data
});




}
/// @nodoc
class __$ShipmentHistoryDtoCopyWithImpl<$Res>
    implements _$ShipmentHistoryDtoCopyWith<$Res> {
  __$ShipmentHistoryDtoCopyWithImpl(this._self, this._then);

  final _ShipmentHistoryDto _self;
  final $Res Function(_ShipmentHistoryDto) _then;

/// Create a copy of ShipmentHistoryDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? at = null,Object? data = null,}) {
  return _then(_ShipmentHistoryDto(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,at: null == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as DateTime,data: null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}

// dart format on
