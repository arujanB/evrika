// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OrderItem {

 int get productId; String get title; int get price; int get quantity; String? get imageUrl;
/// Create a copy of OrderItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderItemCopyWith<OrderItem> get copyWith => _$OrderItemCopyWithImpl<OrderItem>(this as OrderItem, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as OrderItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderItem&&(identical(other.productId, _this.productId) || other.productId == _this.productId)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.imageUrl, _this.imageUrl) || other.imageUrl == _this.imageUrl));
}


@override
int get hashCode {
  final _this = this as OrderItem;
  return Object.hash(runtimeType,_this.productId,_this.title,_this.price,_this.quantity,_this.imageUrl);
}

@override
String toString() {
  final _this = this as OrderItem;
  return 'OrderItem(productId: ${_this.productId}, title: ${_this.title}, price: ${_this.price}, quantity: ${_this.quantity}, imageUrl: ${_this.imageUrl})';
}


}

/// @nodoc
abstract mixin class $OrderItemCopyWith<$Res>  {
  factory $OrderItemCopyWith(OrderItem value, $Res Function(OrderItem) _then) = _$OrderItemCopyWithImpl;
@useResult
$Res call({
 int productId, String title, int price, int quantity, String? imageUrl
});




}
/// @nodoc
class _$OrderItemCopyWithImpl<$Res>
    implements $OrderItemCopyWith<$Res> {
  _$OrderItemCopyWithImpl(this._self, this._then);

  final OrderItem _self;
  final $Res Function(OrderItem) _then;

/// Create a copy of OrderItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? productId = null,Object? title = null,Object? price = null,Object? quantity = null,Object? imageUrl = freezed,}) {
  return _then(OrderItem(
productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as int,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [OrderItem].
extension OrderItemPatterns on OrderItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderItem value)  $default,){
final _that = this;
switch (_that) {
case _OrderItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderItem value)?  $default,){
final _that = this;
switch (_that) {
case _OrderItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int productId,  String title,  int price,  int quantity,  String? imageUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderItem() when $default != null:
return $default(_that.productId,_that.title,_that.price,_that.quantity,_that.imageUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int productId,  String title,  int price,  int quantity,  String? imageUrl)  $default,) {final _that = this;
switch (_that) {
case _OrderItem():
return $default(_that.productId,_that.title,_that.price,_that.quantity,_that.imageUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int productId,  String title,  int price,  int quantity,  String? imageUrl)?  $default,) {final _that = this;
switch (_that) {
case _OrderItem() when $default != null:
return $default(_that.productId,_that.title,_that.price,_that.quantity,_that.imageUrl);case _:
  return null;

}
}

}

/// @nodoc


class _OrderItem implements OrderItem {
  const _OrderItem({required this.productId, required this.title, required this.price, required this.quantity, this.imageUrl});
  

@override final  int productId;
@override final  String title;
@override final  int price;
@override final  int quantity;
@override final  String? imageUrl;

/// Create a copy of OrderItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderItemCopyWith<_OrderItem> get copyWith => __$OrderItemCopyWithImpl<_OrderItem>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderItem&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.title, title) || other.title == title)&&(identical(other.price, price) || other.price == price)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl));
}


@override
int get hashCode {
    return Object.hash(runtimeType,productId,title,price,quantity,imageUrl);
}

@override
String toString() {
    return 'OrderItem(productId: $productId, title: $title, price: $price, quantity: $quantity, imageUrl: $imageUrl)';
}


}

/// @nodoc
abstract mixin class _$OrderItemCopyWith<$Res> implements $OrderItemCopyWith<$Res> {
  factory _$OrderItemCopyWith(_OrderItem value, $Res Function(_OrderItem) _then) = __$OrderItemCopyWithImpl;
@override @useResult
$Res call({
 int productId, String title, int price, int quantity, String? imageUrl
});




}
/// @nodoc
class __$OrderItemCopyWithImpl<$Res>
    implements _$OrderItemCopyWith<$Res> {
  __$OrderItemCopyWithImpl(this._self, this._then);

  final _OrderItem _self;
  final $Res Function(_OrderItem) _then;

/// Create a copy of OrderItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? productId = null,Object? title = null,Object? price = null,Object? quantity = null,Object? imageUrl = freezed,}) {
  return _then(_OrderItem(
productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as int,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$ShipmentStatusDetails {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ShipmentStatusDetails);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ShipmentStatusDetails()';
}


}

/// @nodoc
class $ShipmentStatusDetailsCopyWith<$Res>  {
$ShipmentStatusDetailsCopyWith(ShipmentStatusDetails _, $Res Function(ShipmentStatusDetails) __);
}


/// Adds pattern-matching-related methods to [ShipmentStatusDetails].
extension ShipmentStatusDetailsPatterns on ShipmentStatusDetails {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AcceptedDetails value)?  accepted,TResult Function( ProcessedDetails value)?  processed,TResult Function( AssembledDetails value)?  assembled,TResult Function( HandedToCourierDetails value)?  handedToCourier,TResult Function( AtSortingCenterDetails value)?  atSortingCenter,TResult Function( OutForDeliveryDetails value)?  outForDelivery,TResult Function( AwaitingCustomerDetails value)?  awaitingCustomer,TResult Function( DeliveredDetails value)?  delivered,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AcceptedDetails() when accepted != null:
return accepted(_that);case ProcessedDetails() when processed != null:
return processed(_that);case AssembledDetails() when assembled != null:
return assembled(_that);case HandedToCourierDetails() when handedToCourier != null:
return handedToCourier(_that);case AtSortingCenterDetails() when atSortingCenter != null:
return atSortingCenter(_that);case OutForDeliveryDetails() when outForDelivery != null:
return outForDelivery(_that);case AwaitingCustomerDetails() when awaitingCustomer != null:
return awaitingCustomer(_that);case DeliveredDetails() when delivered != null:
return delivered(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AcceptedDetails value)  accepted,required TResult Function( ProcessedDetails value)  processed,required TResult Function( AssembledDetails value)  assembled,required TResult Function( HandedToCourierDetails value)  handedToCourier,required TResult Function( AtSortingCenterDetails value)  atSortingCenter,required TResult Function( OutForDeliveryDetails value)  outForDelivery,required TResult Function( AwaitingCustomerDetails value)  awaitingCustomer,required TResult Function( DeliveredDetails value)  delivered,}){
final _that = this;
switch (_that) {
case AcceptedDetails():
return accepted(_that);case ProcessedDetails():
return processed(_that);case AssembledDetails():
return assembled(_that);case HandedToCourierDetails():
return handedToCourier(_that);case AtSortingCenterDetails():
return atSortingCenter(_that);case OutForDeliveryDetails():
return outForDelivery(_that);case AwaitingCustomerDetails():
return awaitingCustomer(_that);case DeliveredDetails():
return delivered(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AcceptedDetails value)?  accepted,TResult? Function( ProcessedDetails value)?  processed,TResult? Function( AssembledDetails value)?  assembled,TResult? Function( HandedToCourierDetails value)?  handedToCourier,TResult? Function( AtSortingCenterDetails value)?  atSortingCenter,TResult? Function( OutForDeliveryDetails value)?  outForDelivery,TResult? Function( AwaitingCustomerDetails value)?  awaitingCustomer,TResult? Function( DeliveredDetails value)?  delivered,}){
final _that = this;
switch (_that) {
case AcceptedDetails() when accepted != null:
return accepted(_that);case ProcessedDetails() when processed != null:
return processed(_that);case AssembledDetails() when assembled != null:
return assembled(_that);case HandedToCourierDetails() when handedToCourier != null:
return handedToCourier(_that);case AtSortingCenterDetails() when atSortingCenter != null:
return atSortingCenter(_that);case OutForDeliveryDetails() when outForDelivery != null:
return outForDelivery(_that);case AwaitingCustomerDetails() when awaitingCustomer != null:
return awaitingCustomer(_that);case DeliveredDetails() when delivered != null:
return delivered(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String orderNumber,  DateTime orderedAt)?  accepted,TResult Function()?  processed,TResult Function()?  assembled,TResult Function( String courierService)?  handedToCourier,TResult Function( String centerName,  String city)?  atSortingCenter,TResult Function( DateTime expectedDate)?  outForDelivery,TResult Function( String pickupCode,  String? pickupAddress,  DateTime? windowFrom,  DateTime? windowTo)?  awaitingCustomer,TResult Function( DateTime deliveredAt)?  delivered,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AcceptedDetails() when accepted != null:
return accepted(_that.orderNumber,_that.orderedAt);case ProcessedDetails() when processed != null:
return processed();case AssembledDetails() when assembled != null:
return assembled();case HandedToCourierDetails() when handedToCourier != null:
return handedToCourier(_that.courierService);case AtSortingCenterDetails() when atSortingCenter != null:
return atSortingCenter(_that.centerName,_that.city);case OutForDeliveryDetails() when outForDelivery != null:
return outForDelivery(_that.expectedDate);case AwaitingCustomerDetails() when awaitingCustomer != null:
return awaitingCustomer(_that.pickupCode,_that.pickupAddress,_that.windowFrom,_that.windowTo);case DeliveredDetails() when delivered != null:
return delivered(_that.deliveredAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String orderNumber,  DateTime orderedAt)  accepted,required TResult Function()  processed,required TResult Function()  assembled,required TResult Function( String courierService)  handedToCourier,required TResult Function( String centerName,  String city)  atSortingCenter,required TResult Function( DateTime expectedDate)  outForDelivery,required TResult Function( String pickupCode,  String? pickupAddress,  DateTime? windowFrom,  DateTime? windowTo)  awaitingCustomer,required TResult Function( DateTime deliveredAt)  delivered,}) {final _that = this;
switch (_that) {
case AcceptedDetails():
return accepted(_that.orderNumber,_that.orderedAt);case ProcessedDetails():
return processed();case AssembledDetails():
return assembled();case HandedToCourierDetails():
return handedToCourier(_that.courierService);case AtSortingCenterDetails():
return atSortingCenter(_that.centerName,_that.city);case OutForDeliveryDetails():
return outForDelivery(_that.expectedDate);case AwaitingCustomerDetails():
return awaitingCustomer(_that.pickupCode,_that.pickupAddress,_that.windowFrom,_that.windowTo);case DeliveredDetails():
return delivered(_that.deliveredAt);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String orderNumber,  DateTime orderedAt)?  accepted,TResult? Function()?  processed,TResult? Function()?  assembled,TResult? Function( String courierService)?  handedToCourier,TResult? Function( String centerName,  String city)?  atSortingCenter,TResult? Function( DateTime expectedDate)?  outForDelivery,TResult? Function( String pickupCode,  String? pickupAddress,  DateTime? windowFrom,  DateTime? windowTo)?  awaitingCustomer,TResult? Function( DateTime deliveredAt)?  delivered,}) {final _that = this;
switch (_that) {
case AcceptedDetails() when accepted != null:
return accepted(_that.orderNumber,_that.orderedAt);case ProcessedDetails() when processed != null:
return processed();case AssembledDetails() when assembled != null:
return assembled();case HandedToCourierDetails() when handedToCourier != null:
return handedToCourier(_that.courierService);case AtSortingCenterDetails() when atSortingCenter != null:
return atSortingCenter(_that.centerName,_that.city);case OutForDeliveryDetails() when outForDelivery != null:
return outForDelivery(_that.expectedDate);case AwaitingCustomerDetails() when awaitingCustomer != null:
return awaitingCustomer(_that.pickupCode,_that.pickupAddress,_that.windowFrom,_that.windowTo);case DeliveredDetails() when delivered != null:
return delivered(_that.deliveredAt);case _:
  return null;

}
}

}

/// @nodoc


class AcceptedDetails extends ShipmentStatusDetails {
  const AcceptedDetails({required this.orderNumber, required this.orderedAt}): super._();
  

 final  String orderNumber;
 final  DateTime orderedAt;

/// Create a copy of ShipmentStatusDetails
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AcceptedDetailsCopyWith<AcceptedDetails> get copyWith => _$AcceptedDetailsCopyWithImpl<AcceptedDetails>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AcceptedDetails&&(identical(other.orderNumber, orderNumber) || other.orderNumber == orderNumber)&&(identical(other.orderedAt, orderedAt) || other.orderedAt == orderedAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,orderNumber,orderedAt);
}

@override
String toString() {
    return 'ShipmentStatusDetails.accepted(orderNumber: $orderNumber, orderedAt: $orderedAt)';
}


}

/// @nodoc
abstract mixin class $AcceptedDetailsCopyWith<$Res> implements $ShipmentStatusDetailsCopyWith<$Res> {
  factory $AcceptedDetailsCopyWith(AcceptedDetails value, $Res Function(AcceptedDetails) _then) = _$AcceptedDetailsCopyWithImpl;
@useResult
$Res call({
 String orderNumber, DateTime orderedAt
});




}
/// @nodoc
class _$AcceptedDetailsCopyWithImpl<$Res>
    implements $AcceptedDetailsCopyWith<$Res> {
  _$AcceptedDetailsCopyWithImpl(this._self, this._then);

  final AcceptedDetails _self;
  final $Res Function(AcceptedDetails) _then;

/// Create a copy of ShipmentStatusDetails
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? orderNumber = null,Object? orderedAt = null,}) {
  return _then(AcceptedDetails(
orderNumber: null == orderNumber ? _self.orderNumber : orderNumber // ignore: cast_nullable_to_non_nullable
as String,orderedAt: null == orderedAt ? _self.orderedAt : orderedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

/// @nodoc


class ProcessedDetails extends ShipmentStatusDetails {
  const ProcessedDetails(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ProcessedDetails);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ShipmentStatusDetails.processed()';
}


}




/// @nodoc


class AssembledDetails extends ShipmentStatusDetails {
  const AssembledDetails(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AssembledDetails);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ShipmentStatusDetails.assembled()';
}


}




/// @nodoc


class HandedToCourierDetails extends ShipmentStatusDetails {
  const HandedToCourierDetails({required this.courierService}): super._();
  

 final  String courierService;

/// Create a copy of ShipmentStatusDetails
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HandedToCourierDetailsCopyWith<HandedToCourierDetails> get copyWith => _$HandedToCourierDetailsCopyWithImpl<HandedToCourierDetails>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is HandedToCourierDetails&&(identical(other.courierService, courierService) || other.courierService == courierService));
}


@override
int get hashCode {
    return Object.hash(runtimeType,courierService);
}

@override
String toString() {
    return 'ShipmentStatusDetails.handedToCourier(courierService: $courierService)';
}


}

/// @nodoc
abstract mixin class $HandedToCourierDetailsCopyWith<$Res> implements $ShipmentStatusDetailsCopyWith<$Res> {
  factory $HandedToCourierDetailsCopyWith(HandedToCourierDetails value, $Res Function(HandedToCourierDetails) _then) = _$HandedToCourierDetailsCopyWithImpl;
@useResult
$Res call({
 String courierService
});




}
/// @nodoc
class _$HandedToCourierDetailsCopyWithImpl<$Res>
    implements $HandedToCourierDetailsCopyWith<$Res> {
  _$HandedToCourierDetailsCopyWithImpl(this._self, this._then);

  final HandedToCourierDetails _self;
  final $Res Function(HandedToCourierDetails) _then;

/// Create a copy of ShipmentStatusDetails
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? courierService = null,}) {
  return _then(HandedToCourierDetails(
courierService: null == courierService ? _self.courierService : courierService // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class AtSortingCenterDetails extends ShipmentStatusDetails {
  const AtSortingCenterDetails({required this.centerName, required this.city}): super._();
  

 final  String centerName;
 final  String city;

/// Create a copy of ShipmentStatusDetails
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AtSortingCenterDetailsCopyWith<AtSortingCenterDetails> get copyWith => _$AtSortingCenterDetailsCopyWithImpl<AtSortingCenterDetails>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AtSortingCenterDetails&&(identical(other.centerName, centerName) || other.centerName == centerName)&&(identical(other.city, city) || other.city == city));
}


@override
int get hashCode {
    return Object.hash(runtimeType,centerName,city);
}

@override
String toString() {
    return 'ShipmentStatusDetails.atSortingCenter(centerName: $centerName, city: $city)';
}


}

/// @nodoc
abstract mixin class $AtSortingCenterDetailsCopyWith<$Res> implements $ShipmentStatusDetailsCopyWith<$Res> {
  factory $AtSortingCenterDetailsCopyWith(AtSortingCenterDetails value, $Res Function(AtSortingCenterDetails) _then) = _$AtSortingCenterDetailsCopyWithImpl;
@useResult
$Res call({
 String centerName, String city
});




}
/// @nodoc
class _$AtSortingCenterDetailsCopyWithImpl<$Res>
    implements $AtSortingCenterDetailsCopyWith<$Res> {
  _$AtSortingCenterDetailsCopyWithImpl(this._self, this._then);

  final AtSortingCenterDetails _self;
  final $Res Function(AtSortingCenterDetails) _then;

/// Create a copy of ShipmentStatusDetails
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? centerName = null,Object? city = null,}) {
  return _then(AtSortingCenterDetails(
centerName: null == centerName ? _self.centerName : centerName // ignore: cast_nullable_to_non_nullable
as String,city: null == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class OutForDeliveryDetails extends ShipmentStatusDetails {
  const OutForDeliveryDetails({required this.expectedDate}): super._();
  

 final  DateTime expectedDate;

/// Create a copy of ShipmentStatusDetails
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OutForDeliveryDetailsCopyWith<OutForDeliveryDetails> get copyWith => _$OutForDeliveryDetailsCopyWithImpl<OutForDeliveryDetails>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OutForDeliveryDetails&&(identical(other.expectedDate, expectedDate) || other.expectedDate == expectedDate));
}


@override
int get hashCode {
    return Object.hash(runtimeType,expectedDate);
}

@override
String toString() {
    return 'ShipmentStatusDetails.outForDelivery(expectedDate: $expectedDate)';
}


}

/// @nodoc
abstract mixin class $OutForDeliveryDetailsCopyWith<$Res> implements $ShipmentStatusDetailsCopyWith<$Res> {
  factory $OutForDeliveryDetailsCopyWith(OutForDeliveryDetails value, $Res Function(OutForDeliveryDetails) _then) = _$OutForDeliveryDetailsCopyWithImpl;
@useResult
$Res call({
 DateTime expectedDate
});




}
/// @nodoc
class _$OutForDeliveryDetailsCopyWithImpl<$Res>
    implements $OutForDeliveryDetailsCopyWith<$Res> {
  _$OutForDeliveryDetailsCopyWithImpl(this._self, this._then);

  final OutForDeliveryDetails _self;
  final $Res Function(OutForDeliveryDetails) _then;

/// Create a copy of ShipmentStatusDetails
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? expectedDate = null,}) {
  return _then(OutForDeliveryDetails(
expectedDate: null == expectedDate ? _self.expectedDate : expectedDate // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

/// @nodoc


class AwaitingCustomerDetails extends ShipmentStatusDetails {
  const AwaitingCustomerDetails({required this.pickupCode, this.pickupAddress, this.windowFrom, this.windowTo}): super._();
  

 final  String pickupCode;
 final  String? pickupAddress;
 final  DateTime? windowFrom;
 final  DateTime? windowTo;

/// Create a copy of ShipmentStatusDetails
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AwaitingCustomerDetailsCopyWith<AwaitingCustomerDetails> get copyWith => _$AwaitingCustomerDetailsCopyWithImpl<AwaitingCustomerDetails>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AwaitingCustomerDetails&&(identical(other.pickupCode, pickupCode) || other.pickupCode == pickupCode)&&(identical(other.pickupAddress, pickupAddress) || other.pickupAddress == pickupAddress)&&(identical(other.windowFrom, windowFrom) || other.windowFrom == windowFrom)&&(identical(other.windowTo, windowTo) || other.windowTo == windowTo));
}


@override
int get hashCode {
    return Object.hash(runtimeType,pickupCode,pickupAddress,windowFrom,windowTo);
}

@override
String toString() {
    return 'ShipmentStatusDetails.awaitingCustomer(pickupCode: $pickupCode, pickupAddress: $pickupAddress, windowFrom: $windowFrom, windowTo: $windowTo)';
}


}

/// @nodoc
abstract mixin class $AwaitingCustomerDetailsCopyWith<$Res> implements $ShipmentStatusDetailsCopyWith<$Res> {
  factory $AwaitingCustomerDetailsCopyWith(AwaitingCustomerDetails value, $Res Function(AwaitingCustomerDetails) _then) = _$AwaitingCustomerDetailsCopyWithImpl;
@useResult
$Res call({
 String pickupCode, String? pickupAddress, DateTime? windowFrom, DateTime? windowTo
});




}
/// @nodoc
class _$AwaitingCustomerDetailsCopyWithImpl<$Res>
    implements $AwaitingCustomerDetailsCopyWith<$Res> {
  _$AwaitingCustomerDetailsCopyWithImpl(this._self, this._then);

  final AwaitingCustomerDetails _self;
  final $Res Function(AwaitingCustomerDetails) _then;

/// Create a copy of ShipmentStatusDetails
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? pickupCode = null,Object? pickupAddress = freezed,Object? windowFrom = freezed,Object? windowTo = freezed,}) {
  return _then(AwaitingCustomerDetails(
pickupCode: null == pickupCode ? _self.pickupCode : pickupCode // ignore: cast_nullable_to_non_nullable
as String,pickupAddress: freezed == pickupAddress ? _self.pickupAddress : pickupAddress // ignore: cast_nullable_to_non_nullable
as String?,windowFrom: freezed == windowFrom ? _self.windowFrom : windowFrom // ignore: cast_nullable_to_non_nullable
as DateTime?,windowTo: freezed == windowTo ? _self.windowTo : windowTo // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

/// @nodoc


class DeliveredDetails extends ShipmentStatusDetails {
  const DeliveredDetails({required this.deliveredAt}): super._();
  

 final  DateTime deliveredAt;

/// Create a copy of ShipmentStatusDetails
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeliveredDetailsCopyWith<DeliveredDetails> get copyWith => _$DeliveredDetailsCopyWithImpl<DeliveredDetails>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DeliveredDetails&&(identical(other.deliveredAt, deliveredAt) || other.deliveredAt == deliveredAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,deliveredAt);
}

@override
String toString() {
    return 'ShipmentStatusDetails.delivered(deliveredAt: $deliveredAt)';
}


}

/// @nodoc
abstract mixin class $DeliveredDetailsCopyWith<$Res> implements $ShipmentStatusDetailsCopyWith<$Res> {
  factory $DeliveredDetailsCopyWith(DeliveredDetails value, $Res Function(DeliveredDetails) _then) = _$DeliveredDetailsCopyWithImpl;
@useResult
$Res call({
 DateTime deliveredAt
});




}
/// @nodoc
class _$DeliveredDetailsCopyWithImpl<$Res>
    implements $DeliveredDetailsCopyWith<$Res> {
  _$DeliveredDetailsCopyWithImpl(this._self, this._then);

  final DeliveredDetails _self;
  final $Res Function(DeliveredDetails) _then;

/// Create a copy of ShipmentStatusDetails
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? deliveredAt = null,}) {
  return _then(DeliveredDetails(
deliveredAt: null == deliveredAt ? _self.deliveredAt : deliveredAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

/// @nodoc
mixin _$ShipmentHistoryEntry {

 DateTime get at; ShipmentStatusDetails get details;
/// Create a copy of ShipmentHistoryEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShipmentHistoryEntryCopyWith<ShipmentHistoryEntry> get copyWith => _$ShipmentHistoryEntryCopyWithImpl<ShipmentHistoryEntry>(this as ShipmentHistoryEntry, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ShipmentHistoryEntry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShipmentHistoryEntry&&(identical(other.at, _this.at) || other.at == _this.at)&&(identical(other.details, _this.details) || other.details == _this.details));
}


@override
int get hashCode {
  final _this = this as ShipmentHistoryEntry;
  return Object.hash(runtimeType,_this.at,_this.details);
}

@override
String toString() {
  final _this = this as ShipmentHistoryEntry;
  return 'ShipmentHistoryEntry(at: ${_this.at}, details: ${_this.details})';
}


}

/// @nodoc
abstract mixin class $ShipmentHistoryEntryCopyWith<$Res>  {
  factory $ShipmentHistoryEntryCopyWith(ShipmentHistoryEntry value, $Res Function(ShipmentHistoryEntry) _then) = _$ShipmentHistoryEntryCopyWithImpl;
@useResult
$Res call({
 DateTime at, ShipmentStatusDetails details
});


$ShipmentStatusDetailsCopyWith<$Res> get details;

}
/// @nodoc
class _$ShipmentHistoryEntryCopyWithImpl<$Res>
    implements $ShipmentHistoryEntryCopyWith<$Res> {
  _$ShipmentHistoryEntryCopyWithImpl(this._self, this._then);

  final ShipmentHistoryEntry _self;
  final $Res Function(ShipmentHistoryEntry) _then;

/// Create a copy of ShipmentHistoryEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? at = null,Object? details = null,}) {
  return _then(ShipmentHistoryEntry(
at: null == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as DateTime,details: null == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as ShipmentStatusDetails,
  ));
}
/// Create a copy of ShipmentHistoryEntry
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ShipmentStatusDetailsCopyWith<$Res> get details {
  
  return $ShipmentStatusDetailsCopyWith<$Res>(_self.details, (value) {
    return _then(_self.copyWith(details: value));
  });
}
}


/// Adds pattern-matching-related methods to [ShipmentHistoryEntry].
extension ShipmentHistoryEntryPatterns on ShipmentHistoryEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShipmentHistoryEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShipmentHistoryEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShipmentHistoryEntry value)  $default,){
final _that = this;
switch (_that) {
case _ShipmentHistoryEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShipmentHistoryEntry value)?  $default,){
final _that = this;
switch (_that) {
case _ShipmentHistoryEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime at,  ShipmentStatusDetails details)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShipmentHistoryEntry() when $default != null:
return $default(_that.at,_that.details);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime at,  ShipmentStatusDetails details)  $default,) {final _that = this;
switch (_that) {
case _ShipmentHistoryEntry():
return $default(_that.at,_that.details);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime at,  ShipmentStatusDetails details)?  $default,) {final _that = this;
switch (_that) {
case _ShipmentHistoryEntry() when $default != null:
return $default(_that.at,_that.details);case _:
  return null;

}
}

}

/// @nodoc


class _ShipmentHistoryEntry extends ShipmentHistoryEntry {
  const _ShipmentHistoryEntry({required this.at, required this.details}): super._();
  

@override final  DateTime at;
@override final  ShipmentStatusDetails details;

/// Create a copy of ShipmentHistoryEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShipmentHistoryEntryCopyWith<_ShipmentHistoryEntry> get copyWith => __$ShipmentHistoryEntryCopyWithImpl<_ShipmentHistoryEntry>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShipmentHistoryEntry&&(identical(other.at, at) || other.at == at)&&(identical(other.details, details) || other.details == details));
}


@override
int get hashCode {
    return Object.hash(runtimeType,at,details);
}

@override
String toString() {
    return 'ShipmentHistoryEntry(at: $at, details: $details)';
}


}

/// @nodoc
abstract mixin class _$ShipmentHistoryEntryCopyWith<$Res> implements $ShipmentHistoryEntryCopyWith<$Res> {
  factory _$ShipmentHistoryEntryCopyWith(_ShipmentHistoryEntry value, $Res Function(_ShipmentHistoryEntry) _then) = __$ShipmentHistoryEntryCopyWithImpl;
@override @useResult
$Res call({
 DateTime at, ShipmentStatusDetails details
});


@override $ShipmentStatusDetailsCopyWith<$Res> get details;

}
/// @nodoc
class __$ShipmentHistoryEntryCopyWithImpl<$Res>
    implements _$ShipmentHistoryEntryCopyWith<$Res> {
  __$ShipmentHistoryEntryCopyWithImpl(this._self, this._then);

  final _ShipmentHistoryEntry _self;
  final $Res Function(_ShipmentHistoryEntry) _then;

/// Create a copy of ShipmentHistoryEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? at = null,Object? details = null,}) {
  return _then(_ShipmentHistoryEntry(
at: null == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as DateTime,details: null == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as ShipmentStatusDetails,
  ));
}

/// Create a copy of ShipmentHistoryEntry
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ShipmentStatusDetailsCopyWith<$Res> get details {
  
  return $ShipmentStatusDetailsCopyWith<$Res>(_self.details, (value) {
    return _then(_self.copyWith(details: value));
  });
}
}

/// @nodoc
mixin _$Shipment {

/// Порядковый номер внутри заказа: «1», «2». На экране — «12-1».
 String get id; String get dcId; ShipmentStatus get status; List<OrderItem> get items; List<ShipmentHistoryEntry> get history;
/// Create a copy of Shipment
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShipmentCopyWith<Shipment> get copyWith => _$ShipmentCopyWithImpl<Shipment>(this as Shipment, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Shipment;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Shipment&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.dcId, _this.dcId) || other.dcId == _this.dcId)&&(identical(other.status, _this.status) || other.status == _this.status)&&const DeepCollectionEquality().equals(other.items, _this.items)&&const DeepCollectionEquality().equals(other.history, _this.history));
}


@override
int get hashCode {
  final _this = this as Shipment;
  return Object.hash(runtimeType,_this.id,_this.dcId,_this.status,const DeepCollectionEquality().hash(_this.items),const DeepCollectionEquality().hash(_this.history));
}

@override
String toString() {
  final _this = this as Shipment;
  return 'Shipment(id: ${_this.id}, dcId: ${_this.dcId}, status: ${_this.status}, items: ${_this.items}, history: ${_this.history})';
}


}

/// @nodoc
abstract mixin class $ShipmentCopyWith<$Res>  {
  factory $ShipmentCopyWith(Shipment value, $Res Function(Shipment) _then) = _$ShipmentCopyWithImpl;
@useResult
$Res call({
 String id, String dcId, ShipmentStatus status, List<OrderItem> items, List<ShipmentHistoryEntry> history
});




}
/// @nodoc
class _$ShipmentCopyWithImpl<$Res>
    implements $ShipmentCopyWith<$Res> {
  _$ShipmentCopyWithImpl(this._self, this._then);

  final Shipment _self;
  final $Res Function(Shipment) _then;

/// Create a copy of Shipment
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? dcId = null,Object? status = null,Object? items = null,Object? history = null,}) {
  return _then(Shipment(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,dcId: null == dcId ? _self.dcId : dcId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ShipmentStatus,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<OrderItem>,history: null == history ? _self.history : history // ignore: cast_nullable_to_non_nullable
as List<ShipmentHistoryEntry>,
  ));
}

}


/// Adds pattern-matching-related methods to [Shipment].
extension ShipmentPatterns on Shipment {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Shipment value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Shipment() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Shipment value)  $default,){
final _that = this;
switch (_that) {
case _Shipment():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Shipment value)?  $default,){
final _that = this;
switch (_that) {
case _Shipment() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String dcId,  ShipmentStatus status,  List<OrderItem> items,  List<ShipmentHistoryEntry> history)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Shipment() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String dcId,  ShipmentStatus status,  List<OrderItem> items,  List<ShipmentHistoryEntry> history)  $default,) {final _that = this;
switch (_that) {
case _Shipment():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String dcId,  ShipmentStatus status,  List<OrderItem> items,  List<ShipmentHistoryEntry> history)?  $default,) {final _that = this;
switch (_that) {
case _Shipment() when $default != null:
return $default(_that.id,_that.dcId,_that.status,_that.items,_that.history);case _:
  return null;

}
}

}

/// @nodoc


class _Shipment extends Shipment {
  const _Shipment({required this.id, required this.dcId, required this.status, required  List<OrderItem> items,  List<ShipmentHistoryEntry> history = const <ShipmentHistoryEntry>[]}): _items = items,_history = history,super._();
  

/// Порядковый номер внутри заказа: «1», «2». На экране — «12-1».
@override final  String id;
@override final  String dcId;
@override final  ShipmentStatus status;
 final  List<OrderItem> _items;
@override List<OrderItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

 final  List<ShipmentHistoryEntry> _history;
@override@JsonKey() List<ShipmentHistoryEntry> get history {
  if (_history is EqualUnmodifiableListView) return _history;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_history);
}


/// Create a copy of Shipment
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShipmentCopyWith<_Shipment> get copyWith => __$ShipmentCopyWithImpl<_Shipment>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Shipment&&(identical(other.id, id) || other.id == id)&&(identical(other.dcId, dcId) || other.dcId == dcId)&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.items, _items)&&const DeepCollectionEquality().equals(other.history, _history));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,dcId,status,const DeepCollectionEquality().hash(_items),const DeepCollectionEquality().hash(_history));
}

@override
String toString() {
    return 'Shipment(id: $id, dcId: $dcId, status: $status, items: $items, history: $history)';
}


}

/// @nodoc
abstract mixin class _$ShipmentCopyWith<$Res> implements $ShipmentCopyWith<$Res> {
  factory _$ShipmentCopyWith(_Shipment value, $Res Function(_Shipment) _then) = __$ShipmentCopyWithImpl;
@override @useResult
$Res call({
 String id, String dcId, ShipmentStatus status, List<OrderItem> items, List<ShipmentHistoryEntry> history
});




}
/// @nodoc
class __$ShipmentCopyWithImpl<$Res>
    implements _$ShipmentCopyWith<$Res> {
  __$ShipmentCopyWithImpl(this._self, this._then);

  final _Shipment _self;
  final $Res Function(_Shipment) _then;

/// Create a copy of Shipment
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? dcId = null,Object? status = null,Object? items = null,Object? history = null,}) {
  return _then(_Shipment(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,dcId: null == dcId ? _self.dcId : dcId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ShipmentStatus,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<OrderItem>,history: null == history ? _self._history : history // ignore: cast_nullable_to_non_nullable
as List<ShipmentHistoryEntry>,
  ));
}


}

/// @nodoc
mixin _$Order {

 String get id; int get userId; DateTime get createdAt; OrderStatus get status; PaymentMethod get paymentMethod; PaymentStatus get paymentStatus; DeliveryType get deliveryType;/// Магазин самовывоза. Только при [DeliveryType.pickup].
 int? get storeId;/// Адрес магазина самовывоза — снимок на момент заказа.
 String? get storeAddress;/// Адрес доставки. Только при [DeliveryType.delivery].
 String? get address; int get total; List<Shipment> get shipments;
/// Create a copy of Order
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderCopyWith<Order> get copyWith => _$OrderCopyWithImpl<Order>(this as Order, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Order;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Order&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.paymentMethod, _this.paymentMethod) || other.paymentMethod == _this.paymentMethod)&&(identical(other.paymentStatus, _this.paymentStatus) || other.paymentStatus == _this.paymentStatus)&&(identical(other.deliveryType, _this.deliveryType) || other.deliveryType == _this.deliveryType)&&(identical(other.storeId, _this.storeId) || other.storeId == _this.storeId)&&(identical(other.storeAddress, _this.storeAddress) || other.storeAddress == _this.storeAddress)&&(identical(other.address, _this.address) || other.address == _this.address)&&(identical(other.total, _this.total) || other.total == _this.total)&&const DeepCollectionEquality().equals(other.shipments, _this.shipments));
}


@override
int get hashCode {
  final _this = this as Order;
  return Object.hash(runtimeType,_this.id,_this.userId,_this.createdAt,_this.status,_this.paymentMethod,_this.paymentStatus,_this.deliveryType,_this.storeId,_this.storeAddress,_this.address,_this.total,const DeepCollectionEquality().hash(_this.shipments));
}

@override
String toString() {
  final _this = this as Order;
  return 'Order(id: ${_this.id}, userId: ${_this.userId}, createdAt: ${_this.createdAt}, status: ${_this.status}, paymentMethod: ${_this.paymentMethod}, paymentStatus: ${_this.paymentStatus}, deliveryType: ${_this.deliveryType}, storeId: ${_this.storeId}, storeAddress: ${_this.storeAddress}, address: ${_this.address}, total: ${_this.total}, shipments: ${_this.shipments})';
}


}

/// @nodoc
abstract mixin class $OrderCopyWith<$Res>  {
  factory $OrderCopyWith(Order value, $Res Function(Order) _then) = _$OrderCopyWithImpl;
@useResult
$Res call({
 String id, int userId, DateTime createdAt, OrderStatus status, PaymentMethod paymentMethod, PaymentStatus paymentStatus, DeliveryType deliveryType, int? storeId, String? storeAddress, String? address, int total, List<Shipment> shipments
});




}
/// @nodoc
class _$OrderCopyWithImpl<$Res>
    implements $OrderCopyWith<$Res> {
  _$OrderCopyWithImpl(this._self, this._then);

  final Order _self;
  final $Res Function(Order) _then;

/// Create a copy of Order
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? userId = null,Object? createdAt = null,Object? status = null,Object? paymentMethod = null,Object? paymentStatus = null,Object? deliveryType = null,Object? storeId = freezed,Object? storeAddress = freezed,Object? address = freezed,Object? total = null,Object? shipments = null,}) {
  return _then(Order(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as OrderStatus,paymentMethod: null == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as PaymentMethod,paymentStatus: null == paymentStatus ? _self.paymentStatus : paymentStatus // ignore: cast_nullable_to_non_nullable
as PaymentStatus,deliveryType: null == deliveryType ? _self.deliveryType : deliveryType // ignore: cast_nullable_to_non_nullable
as DeliveryType,storeId: freezed == storeId ? _self.storeId : storeId // ignore: cast_nullable_to_non_nullable
as int?,storeAddress: freezed == storeAddress ? _self.storeAddress : storeAddress // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,shipments: null == shipments ? _self.shipments : shipments // ignore: cast_nullable_to_non_nullable
as List<Shipment>,
  ));
}

}


/// Adds pattern-matching-related methods to [Order].
extension OrderPatterns on Order {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Order value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Order() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Order value)  $default,){
final _that = this;
switch (_that) {
case _Order():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Order value)?  $default,){
final _that = this;
switch (_that) {
case _Order() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  int userId,  DateTime createdAt,  OrderStatus status,  PaymentMethod paymentMethod,  PaymentStatus paymentStatus,  DeliveryType deliveryType,  int? storeId,  String? storeAddress,  String? address,  int total,  List<Shipment> shipments)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Order() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  int userId,  DateTime createdAt,  OrderStatus status,  PaymentMethod paymentMethod,  PaymentStatus paymentStatus,  DeliveryType deliveryType,  int? storeId,  String? storeAddress,  String? address,  int total,  List<Shipment> shipments)  $default,) {final _that = this;
switch (_that) {
case _Order():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  int userId,  DateTime createdAt,  OrderStatus status,  PaymentMethod paymentMethod,  PaymentStatus paymentStatus,  DeliveryType deliveryType,  int? storeId,  String? storeAddress,  String? address,  int total,  List<Shipment> shipments)?  $default,) {final _that = this;
switch (_that) {
case _Order() when $default != null:
return $default(_that.id,_that.userId,_that.createdAt,_that.status,_that.paymentMethod,_that.paymentStatus,_that.deliveryType,_that.storeId,_that.storeAddress,_that.address,_that.total,_that.shipments);case _:
  return null;

}
}

}

/// @nodoc


class _Order extends Order {
  const _Order({required this.id, required this.userId, required this.createdAt, required this.status, required this.paymentMethod, required this.paymentStatus, required this.deliveryType, this.storeId, this.storeAddress, this.address, required this.total,  List<Shipment> shipments = const <Shipment>[]}): _shipments = shipments,super._();
  

@override final  String id;
@override final  int userId;
@override final  DateTime createdAt;
@override final  OrderStatus status;
@override final  PaymentMethod paymentMethod;
@override final  PaymentStatus paymentStatus;
@override final  DeliveryType deliveryType;
/// Магазин самовывоза. Только при [DeliveryType.pickup].
@override final  int? storeId;
/// Адрес магазина самовывоза — снимок на момент заказа.
@override final  String? storeAddress;
/// Адрес доставки. Только при [DeliveryType.delivery].
@override final  String? address;
@override final  int total;
 final  List<Shipment> _shipments;
@override@JsonKey() List<Shipment> get shipments {
  if (_shipments is EqualUnmodifiableListView) return _shipments;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_shipments);
}


/// Create a copy of Order
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderCopyWith<_Order> get copyWith => __$OrderCopyWithImpl<_Order>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Order&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.status, status) || other.status == status)&&(identical(other.paymentMethod, paymentMethod) || other.paymentMethod == paymentMethod)&&(identical(other.paymentStatus, paymentStatus) || other.paymentStatus == paymentStatus)&&(identical(other.deliveryType, deliveryType) || other.deliveryType == deliveryType)&&(identical(other.storeId, storeId) || other.storeId == storeId)&&(identical(other.storeAddress, storeAddress) || other.storeAddress == storeAddress)&&(identical(other.address, address) || other.address == address)&&(identical(other.total, total) || other.total == total)&&const DeepCollectionEquality().equals(other.shipments, _shipments));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,userId,createdAt,status,paymentMethod,paymentStatus,deliveryType,storeId,storeAddress,address,total,const DeepCollectionEquality().hash(_shipments));
}

@override
String toString() {
    return 'Order(id: $id, userId: $userId, createdAt: $createdAt, status: $status, paymentMethod: $paymentMethod, paymentStatus: $paymentStatus, deliveryType: $deliveryType, storeId: $storeId, storeAddress: $storeAddress, address: $address, total: $total, shipments: $shipments)';
}


}

/// @nodoc
abstract mixin class _$OrderCopyWith<$Res> implements $OrderCopyWith<$Res> {
  factory _$OrderCopyWith(_Order value, $Res Function(_Order) _then) = __$OrderCopyWithImpl;
@override @useResult
$Res call({
 String id, int userId, DateTime createdAt, OrderStatus status, PaymentMethod paymentMethod, PaymentStatus paymentStatus, DeliveryType deliveryType, int? storeId, String? storeAddress, String? address, int total, List<Shipment> shipments
});




}
/// @nodoc
class __$OrderCopyWithImpl<$Res>
    implements _$OrderCopyWith<$Res> {
  __$OrderCopyWithImpl(this._self, this._then);

  final _Order _self;
  final $Res Function(_Order) _then;

/// Create a copy of Order
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? userId = null,Object? createdAt = null,Object? status = null,Object? paymentMethod = null,Object? paymentStatus = null,Object? deliveryType = null,Object? storeId = freezed,Object? storeAddress = freezed,Object? address = freezed,Object? total = null,Object? shipments = null,}) {
  return _then(_Order(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as OrderStatus,paymentMethod: null == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as PaymentMethod,paymentStatus: null == paymentStatus ? _self.paymentStatus : paymentStatus // ignore: cast_nullable_to_non_nullable
as PaymentStatus,deliveryType: null == deliveryType ? _self.deliveryType : deliveryType // ignore: cast_nullable_to_non_nullable
as DeliveryType,storeId: freezed == storeId ? _self.storeId : storeId // ignore: cast_nullable_to_non_nullable
as int?,storeAddress: freezed == storeAddress ? _self.storeAddress : storeAddress // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,shipments: null == shipments ? _self._shipments : shipments // ignore: cast_nullable_to_non_nullable
as List<Shipment>,
  ));
}


}

// dart format on
