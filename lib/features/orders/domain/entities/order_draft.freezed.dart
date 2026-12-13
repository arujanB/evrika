// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_draft.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OrderDraft {

 int get userId; DeliveryType get deliveryType; int? get storeId;/// «Город, адрес» выбранного магазина: снимок для экрана заказа.
 String? get storeAddress; String? get address; PaymentMethod get paymentMethod; List<CartItem> get items;
/// Create a copy of OrderDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderDraftCopyWith<OrderDraft> get copyWith => _$OrderDraftCopyWithImpl<OrderDraft>(this as OrderDraft, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as OrderDraft;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderDraft&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.deliveryType, _this.deliveryType) || other.deliveryType == _this.deliveryType)&&(identical(other.storeId, _this.storeId) || other.storeId == _this.storeId)&&(identical(other.storeAddress, _this.storeAddress) || other.storeAddress == _this.storeAddress)&&(identical(other.address, _this.address) || other.address == _this.address)&&(identical(other.paymentMethod, _this.paymentMethod) || other.paymentMethod == _this.paymentMethod)&&const DeepCollectionEquality().equals(other.items, _this.items));
}


@override
int get hashCode {
  final _this = this as OrderDraft;
  return Object.hash(runtimeType,_this.userId,_this.deliveryType,_this.storeId,_this.storeAddress,_this.address,_this.paymentMethod,const DeepCollectionEquality().hash(_this.items));
}

@override
String toString() {
  final _this = this as OrderDraft;
  return 'OrderDraft(userId: ${_this.userId}, deliveryType: ${_this.deliveryType}, storeId: ${_this.storeId}, storeAddress: ${_this.storeAddress}, address: ${_this.address}, paymentMethod: ${_this.paymentMethod}, items: ${_this.items})';
}


}

/// @nodoc
abstract mixin class $OrderDraftCopyWith<$Res>  {
  factory $OrderDraftCopyWith(OrderDraft value, $Res Function(OrderDraft) _then) = _$OrderDraftCopyWithImpl;
@useResult
$Res call({
 int userId, DeliveryType deliveryType, int? storeId, String? storeAddress, String? address, PaymentMethod paymentMethod, List<CartItem> items
});




}
/// @nodoc
class _$OrderDraftCopyWithImpl<$Res>
    implements $OrderDraftCopyWith<$Res> {
  _$OrderDraftCopyWithImpl(this._self, this._then);

  final OrderDraft _self;
  final $Res Function(OrderDraft) _then;

/// Create a copy of OrderDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? userId = null,Object? deliveryType = null,Object? storeId = freezed,Object? storeAddress = freezed,Object? address = freezed,Object? paymentMethod = null,Object? items = null,}) {
  return _then(OrderDraft(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,deliveryType: null == deliveryType ? _self.deliveryType : deliveryType // ignore: cast_nullable_to_non_nullable
as DeliveryType,storeId: freezed == storeId ? _self.storeId : storeId // ignore: cast_nullable_to_non_nullable
as int?,storeAddress: freezed == storeAddress ? _self.storeAddress : storeAddress // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,paymentMethod: null == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as PaymentMethod,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<CartItem>,
  ));
}

}


/// Adds pattern-matching-related methods to [OrderDraft].
extension OrderDraftPatterns on OrderDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderDraft value)  $default,){
final _that = this;
switch (_that) {
case _OrderDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderDraft value)?  $default,){
final _that = this;
switch (_that) {
case _OrderDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int userId,  DeliveryType deliveryType,  int? storeId,  String? storeAddress,  String? address,  PaymentMethod paymentMethod,  List<CartItem> items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderDraft() when $default != null:
return $default(_that.userId,_that.deliveryType,_that.storeId,_that.storeAddress,_that.address,_that.paymentMethod,_that.items);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int userId,  DeliveryType deliveryType,  int? storeId,  String? storeAddress,  String? address,  PaymentMethod paymentMethod,  List<CartItem> items)  $default,) {final _that = this;
switch (_that) {
case _OrderDraft():
return $default(_that.userId,_that.deliveryType,_that.storeId,_that.storeAddress,_that.address,_that.paymentMethod,_that.items);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int userId,  DeliveryType deliveryType,  int? storeId,  String? storeAddress,  String? address,  PaymentMethod paymentMethod,  List<CartItem> items)?  $default,) {final _that = this;
switch (_that) {
case _OrderDraft() when $default != null:
return $default(_that.userId,_that.deliveryType,_that.storeId,_that.storeAddress,_that.address,_that.paymentMethod,_that.items);case _:
  return null;

}
}

}

/// @nodoc


class _OrderDraft implements OrderDraft {
  const _OrderDraft({required this.userId, required this.deliveryType, this.storeId, this.storeAddress, this.address, required this.paymentMethod, required  List<CartItem> items}): _items = items;
  

@override final  int userId;
@override final  DeliveryType deliveryType;
@override final  int? storeId;
/// «Город, адрес» выбранного магазина: снимок для экрана заказа.
@override final  String? storeAddress;
@override final  String? address;
@override final  PaymentMethod paymentMethod;
 final  List<CartItem> _items;
@override List<CartItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of OrderDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderDraftCopyWith<_OrderDraft> get copyWith => __$OrderDraftCopyWithImpl<_OrderDraft>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderDraft&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.deliveryType, deliveryType) || other.deliveryType == deliveryType)&&(identical(other.storeId, storeId) || other.storeId == storeId)&&(identical(other.storeAddress, storeAddress) || other.storeAddress == storeAddress)&&(identical(other.address, address) || other.address == address)&&(identical(other.paymentMethod, paymentMethod) || other.paymentMethod == paymentMethod)&&const DeepCollectionEquality().equals(other.items, _items));
}


@override
int get hashCode {
    return Object.hash(runtimeType,userId,deliveryType,storeId,storeAddress,address,paymentMethod,const DeepCollectionEquality().hash(_items));
}

@override
String toString() {
    return 'OrderDraft(userId: $userId, deliveryType: $deliveryType, storeId: $storeId, storeAddress: $storeAddress, address: $address, paymentMethod: $paymentMethod, items: $items)';
}


}

/// @nodoc
abstract mixin class _$OrderDraftCopyWith<$Res> implements $OrderDraftCopyWith<$Res> {
  factory _$OrderDraftCopyWith(_OrderDraft value, $Res Function(_OrderDraft) _then) = __$OrderDraftCopyWithImpl;
@override @useResult
$Res call({
 int userId, DeliveryType deliveryType, int? storeId, String? storeAddress, String? address, PaymentMethod paymentMethod, List<CartItem> items
});




}
/// @nodoc
class __$OrderDraftCopyWithImpl<$Res>
    implements _$OrderDraftCopyWith<$Res> {
  __$OrderDraftCopyWithImpl(this._self, this._then);

  final _OrderDraft _self;
  final $Res Function(_OrderDraft) _then;

/// Create a copy of OrderDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? userId = null,Object? deliveryType = null,Object? storeId = freezed,Object? storeAddress = freezed,Object? address = freezed,Object? paymentMethod = null,Object? items = null,}) {
  return _then(_OrderDraft(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,deliveryType: null == deliveryType ? _self.deliveryType : deliveryType // ignore: cast_nullable_to_non_nullable
as DeliveryType,storeId: freezed == storeId ? _self.storeId : storeId // ignore: cast_nullable_to_non_nullable
as int?,storeAddress: freezed == storeAddress ? _self.storeAddress : storeAddress // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,paymentMethod: null == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as PaymentMethod,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<CartItem>,
  ));
}


}

// dart format on
