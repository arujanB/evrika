// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'evrika_product_data_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EvrikaProductDataDto {

 int get productId; String? get brand; String get title; String get description; num get price; num? get oldPrice; int get stock; String get dcId; List<String> get images; List<ProductSpecDto> get specs;
/// Create a copy of EvrikaProductDataDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EvrikaProductDataDtoCopyWith<EvrikaProductDataDto> get copyWith => _$EvrikaProductDataDtoCopyWithImpl<EvrikaProductDataDto>(this as EvrikaProductDataDto, _$identity);

  /// Serializes this EvrikaProductDataDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EvrikaProductDataDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EvrikaProductDataDto&&(identical(other.productId, _this.productId) || other.productId == _this.productId)&&(identical(other.brand, _this.brand) || other.brand == _this.brand)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.oldPrice, _this.oldPrice) || other.oldPrice == _this.oldPrice)&&(identical(other.stock, _this.stock) || other.stock == _this.stock)&&(identical(other.dcId, _this.dcId) || other.dcId == _this.dcId)&&const DeepCollectionEquality().equals(other.images, _this.images)&&const DeepCollectionEquality().equals(other.specs, _this.specs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EvrikaProductDataDto;
  return Object.hash(runtimeType,_this.productId,_this.brand,_this.title,_this.description,_this.price,_this.oldPrice,_this.stock,_this.dcId,const DeepCollectionEquality().hash(_this.images),const DeepCollectionEquality().hash(_this.specs));
}

@override
String toString() {
  final _this = this as EvrikaProductDataDto;
  return 'EvrikaProductDataDto(productId: ${_this.productId}, brand: ${_this.brand}, title: ${_this.title}, description: ${_this.description}, price: ${_this.price}, oldPrice: ${_this.oldPrice}, stock: ${_this.stock}, dcId: ${_this.dcId}, images: ${_this.images}, specs: ${_this.specs})';
}


}

/// @nodoc
abstract mixin class $EvrikaProductDataDtoCopyWith<$Res>  {
  factory $EvrikaProductDataDtoCopyWith(EvrikaProductDataDto value, $Res Function(EvrikaProductDataDto) _then) = _$EvrikaProductDataDtoCopyWithImpl;
@useResult
$Res call({
 int productId, String? brand, String title, String description, num price, num? oldPrice, int stock, String dcId, List<String> images, List<ProductSpecDto> specs
});




}
/// @nodoc
class _$EvrikaProductDataDtoCopyWithImpl<$Res>
    implements $EvrikaProductDataDtoCopyWith<$Res> {
  _$EvrikaProductDataDtoCopyWithImpl(this._self, this._then);

  final EvrikaProductDataDto _self;
  final $Res Function(EvrikaProductDataDto) _then;

/// Create a copy of EvrikaProductDataDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? productId = null,Object? brand = freezed,Object? title = null,Object? description = null,Object? price = null,Object? oldPrice = freezed,Object? stock = null,Object? dcId = null,Object? images = null,Object? specs = null,}) {
  return _then(EvrikaProductDataDto(
productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as int,brand: freezed == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as String?,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as num,oldPrice: freezed == oldPrice ? _self.oldPrice : oldPrice // ignore: cast_nullable_to_non_nullable
as num?,stock: null == stock ? _self.stock : stock // ignore: cast_nullable_to_non_nullable
as int,dcId: null == dcId ? _self.dcId : dcId // ignore: cast_nullable_to_non_nullable
as String,images: null == images ? _self.images : images // ignore: cast_nullable_to_non_nullable
as List<String>,specs: null == specs ? _self.specs : specs // ignore: cast_nullable_to_non_nullable
as List<ProductSpecDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [EvrikaProductDataDto].
extension EvrikaProductDataDtoPatterns on EvrikaProductDataDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EvrikaProductDataDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EvrikaProductDataDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EvrikaProductDataDto value)  $default,){
final _that = this;
switch (_that) {
case _EvrikaProductDataDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EvrikaProductDataDto value)?  $default,){
final _that = this;
switch (_that) {
case _EvrikaProductDataDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int productId,  String? brand,  String title,  String description,  num price,  num? oldPrice,  int stock,  String dcId,  List<String> images,  List<ProductSpecDto> specs)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EvrikaProductDataDto() when $default != null:
return $default(_that.productId,_that.brand,_that.title,_that.description,_that.price,_that.oldPrice,_that.stock,_that.dcId,_that.images,_that.specs);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int productId,  String? brand,  String title,  String description,  num price,  num? oldPrice,  int stock,  String dcId,  List<String> images,  List<ProductSpecDto> specs)  $default,) {final _that = this;
switch (_that) {
case _EvrikaProductDataDto():
return $default(_that.productId,_that.brand,_that.title,_that.description,_that.price,_that.oldPrice,_that.stock,_that.dcId,_that.images,_that.specs);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int productId,  String? brand,  String title,  String description,  num price,  num? oldPrice,  int stock,  String dcId,  List<String> images,  List<ProductSpecDto> specs)?  $default,) {final _that = this;
switch (_that) {
case _EvrikaProductDataDto() when $default != null:
return $default(_that.productId,_that.brand,_that.title,_that.description,_that.price,_that.oldPrice,_that.stock,_that.dcId,_that.images,_that.specs);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EvrikaProductDataDto implements EvrikaProductDataDto {
  const _EvrikaProductDataDto({required this.productId, this.brand, this.title = '', this.description = '', required this.price, this.oldPrice, this.stock = 0, this.dcId = '',  List<String> images = const <String>[],  List<ProductSpecDto> specs = const <ProductSpecDto>[]}): _images = images,_specs = specs;
  factory _EvrikaProductDataDto.fromJson(Map<String, dynamic> json) => _$EvrikaProductDataDtoFromJson(json);

@override final  int productId;
@override final  String? brand;
@override@JsonKey() final  String title;
@override@JsonKey() final  String description;
@override final  num price;
@override final  num? oldPrice;
@override@JsonKey() final  int stock;
@override@JsonKey() final  String dcId;
 final  List<String> _images;
@override@JsonKey() List<String> get images {
  if (_images is EqualUnmodifiableListView) return _images;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_images);
}

 final  List<ProductSpecDto> _specs;
@override@JsonKey() List<ProductSpecDto> get specs {
  if (_specs is EqualUnmodifiableListView) return _specs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_specs);
}


/// Create a copy of EvrikaProductDataDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EvrikaProductDataDtoCopyWith<_EvrikaProductDataDto> get copyWith => __$EvrikaProductDataDtoCopyWithImpl<_EvrikaProductDataDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EvrikaProductDataDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EvrikaProductDataDto&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.brand, brand) || other.brand == brand)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.price, price) || other.price == price)&&(identical(other.oldPrice, oldPrice) || other.oldPrice == oldPrice)&&(identical(other.stock, stock) || other.stock == stock)&&(identical(other.dcId, dcId) || other.dcId == dcId)&&const DeepCollectionEquality().equals(other.images, _images)&&const DeepCollectionEquality().equals(other.specs, _specs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,productId,brand,title,description,price,oldPrice,stock,dcId,const DeepCollectionEquality().hash(_images),const DeepCollectionEquality().hash(_specs));
}

@override
String toString() {
    return 'EvrikaProductDataDto(productId: $productId, brand: $brand, title: $title, description: $description, price: $price, oldPrice: $oldPrice, stock: $stock, dcId: $dcId, images: $images, specs: $specs)';
}


}

/// @nodoc
abstract mixin class _$EvrikaProductDataDtoCopyWith<$Res> implements $EvrikaProductDataDtoCopyWith<$Res> {
  factory _$EvrikaProductDataDtoCopyWith(_EvrikaProductDataDto value, $Res Function(_EvrikaProductDataDto) _then) = __$EvrikaProductDataDtoCopyWithImpl;
@override @useResult
$Res call({
 int productId, String? brand, String title, String description, num price, num? oldPrice, int stock, String dcId, List<String> images, List<ProductSpecDto> specs
});




}
/// @nodoc
class __$EvrikaProductDataDtoCopyWithImpl<$Res>
    implements _$EvrikaProductDataDtoCopyWith<$Res> {
  __$EvrikaProductDataDtoCopyWithImpl(this._self, this._then);

  final _EvrikaProductDataDto _self;
  final $Res Function(_EvrikaProductDataDto) _then;

/// Create a copy of EvrikaProductDataDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? productId = null,Object? brand = freezed,Object? title = null,Object? description = null,Object? price = null,Object? oldPrice = freezed,Object? stock = null,Object? dcId = null,Object? images = null,Object? specs = null,}) {
  return _then(_EvrikaProductDataDto(
productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as int,brand: freezed == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as String?,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as num,oldPrice: freezed == oldPrice ? _self.oldPrice : oldPrice // ignore: cast_nullable_to_non_nullable
as num?,stock: null == stock ? _self.stock : stock // ignore: cast_nullable_to_non_nullable
as int,dcId: null == dcId ? _self.dcId : dcId // ignore: cast_nullable_to_non_nullable
as String,images: null == images ? _self._images : images // ignore: cast_nullable_to_non_nullable
as List<String>,specs: null == specs ? _self._specs : specs // ignore: cast_nullable_to_non_nullable
as List<ProductSpecDto>,
  ));
}


}

// dart format on
