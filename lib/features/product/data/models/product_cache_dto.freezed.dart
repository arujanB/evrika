// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_cache_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProductCacheDto {

 int get id; String get title; String get description; String? get brand; int get price; int? get oldPrice; int get stock; List<String> get images; String? get thumbnailUrl; String get dcId; List<ProductSpecDto> get specs;
/// Create a copy of ProductCacheDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductCacheDtoCopyWith<ProductCacheDto> get copyWith => _$ProductCacheDtoCopyWithImpl<ProductCacheDto>(this as ProductCacheDto, _$identity);

  /// Serializes this ProductCacheDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ProductCacheDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductCacheDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.brand, _this.brand) || other.brand == _this.brand)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.oldPrice, _this.oldPrice) || other.oldPrice == _this.oldPrice)&&(identical(other.stock, _this.stock) || other.stock == _this.stock)&&const DeepCollectionEquality().equals(other.images, _this.images)&&(identical(other.thumbnailUrl, _this.thumbnailUrl) || other.thumbnailUrl == _this.thumbnailUrl)&&(identical(other.dcId, _this.dcId) || other.dcId == _this.dcId)&&const DeepCollectionEquality().equals(other.specs, _this.specs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ProductCacheDto;
  return Object.hash(runtimeType,_this.id,_this.title,_this.description,_this.brand,_this.price,_this.oldPrice,_this.stock,const DeepCollectionEquality().hash(_this.images),_this.thumbnailUrl,_this.dcId,const DeepCollectionEquality().hash(_this.specs));
}

@override
String toString() {
  final _this = this as ProductCacheDto;
  return 'ProductCacheDto(id: ${_this.id}, title: ${_this.title}, description: ${_this.description}, brand: ${_this.brand}, price: ${_this.price}, oldPrice: ${_this.oldPrice}, stock: ${_this.stock}, images: ${_this.images}, thumbnailUrl: ${_this.thumbnailUrl}, dcId: ${_this.dcId}, specs: ${_this.specs})';
}


}

/// @nodoc
abstract mixin class $ProductCacheDtoCopyWith<$Res>  {
  factory $ProductCacheDtoCopyWith(ProductCacheDto value, $Res Function(ProductCacheDto) _then) = _$ProductCacheDtoCopyWithImpl;
@useResult
$Res call({
 int id, String title, String description, String? brand, int price, int? oldPrice, int stock, List<String> images, String? thumbnailUrl, String dcId, List<ProductSpecDto> specs
});




}
/// @nodoc
class _$ProductCacheDtoCopyWithImpl<$Res>
    implements $ProductCacheDtoCopyWith<$Res> {
  _$ProductCacheDtoCopyWithImpl(this._self, this._then);

  final ProductCacheDto _self;
  final $Res Function(ProductCacheDto) _then;

/// Create a copy of ProductCacheDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? description = null,Object? brand = freezed,Object? price = null,Object? oldPrice = freezed,Object? stock = null,Object? images = null,Object? thumbnailUrl = freezed,Object? dcId = null,Object? specs = null,}) {
  return _then(ProductCacheDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,brand: freezed == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as String?,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as int,oldPrice: freezed == oldPrice ? _self.oldPrice : oldPrice // ignore: cast_nullable_to_non_nullable
as int?,stock: null == stock ? _self.stock : stock // ignore: cast_nullable_to_non_nullable
as int,images: null == images ? _self.images : images // ignore: cast_nullable_to_non_nullable
as List<String>,thumbnailUrl: freezed == thumbnailUrl ? _self.thumbnailUrl : thumbnailUrl // ignore: cast_nullable_to_non_nullable
as String?,dcId: null == dcId ? _self.dcId : dcId // ignore: cast_nullable_to_non_nullable
as String,specs: null == specs ? _self.specs : specs // ignore: cast_nullable_to_non_nullable
as List<ProductSpecDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductCacheDto].
extension ProductCacheDtoPatterns on ProductCacheDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductCacheDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductCacheDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductCacheDto value)  $default,){
final _that = this;
switch (_that) {
case _ProductCacheDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductCacheDto value)?  $default,){
final _that = this;
switch (_that) {
case _ProductCacheDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String title,  String description,  String? brand,  int price,  int? oldPrice,  int stock,  List<String> images,  String? thumbnailUrl,  String dcId,  List<ProductSpecDto> specs)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductCacheDto() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.brand,_that.price,_that.oldPrice,_that.stock,_that.images,_that.thumbnailUrl,_that.dcId,_that.specs);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String title,  String description,  String? brand,  int price,  int? oldPrice,  int stock,  List<String> images,  String? thumbnailUrl,  String dcId,  List<ProductSpecDto> specs)  $default,) {final _that = this;
switch (_that) {
case _ProductCacheDto():
return $default(_that.id,_that.title,_that.description,_that.brand,_that.price,_that.oldPrice,_that.stock,_that.images,_that.thumbnailUrl,_that.dcId,_that.specs);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String title,  String description,  String? brand,  int price,  int? oldPrice,  int stock,  List<String> images,  String? thumbnailUrl,  String dcId,  List<ProductSpecDto> specs)?  $default,) {final _that = this;
switch (_that) {
case _ProductCacheDto() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.brand,_that.price,_that.oldPrice,_that.stock,_that.images,_that.thumbnailUrl,_that.dcId,_that.specs);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProductCacheDto implements ProductCacheDto {
  const _ProductCacheDto({required this.id, required this.title, this.description = '', this.brand, required this.price, this.oldPrice, required this.stock,  List<String> images = const <String>[], this.thumbnailUrl, required this.dcId,  List<ProductSpecDto> specs = const <ProductSpecDto>[]}): _images = images,_specs = specs;
  factory _ProductCacheDto.fromJson(Map<String, dynamic> json) => _$ProductCacheDtoFromJson(json);

@override final  int id;
@override final  String title;
@override@JsonKey() final  String description;
@override final  String? brand;
@override final  int price;
@override final  int? oldPrice;
@override final  int stock;
 final  List<String> _images;
@override@JsonKey() List<String> get images {
  if (_images is EqualUnmodifiableListView) return _images;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_images);
}

@override final  String? thumbnailUrl;
@override final  String dcId;
 final  List<ProductSpecDto> _specs;
@override@JsonKey() List<ProductSpecDto> get specs {
  if (_specs is EqualUnmodifiableListView) return _specs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_specs);
}


/// Create a copy of ProductCacheDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductCacheDtoCopyWith<_ProductCacheDto> get copyWith => __$ProductCacheDtoCopyWithImpl<_ProductCacheDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductCacheDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductCacheDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.brand, brand) || other.brand == brand)&&(identical(other.price, price) || other.price == price)&&(identical(other.oldPrice, oldPrice) || other.oldPrice == oldPrice)&&(identical(other.stock, stock) || other.stock == stock)&&const DeepCollectionEquality().equals(other.images, _images)&&(identical(other.thumbnailUrl, thumbnailUrl) || other.thumbnailUrl == thumbnailUrl)&&(identical(other.dcId, dcId) || other.dcId == dcId)&&const DeepCollectionEquality().equals(other.specs, _specs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,description,brand,price,oldPrice,stock,const DeepCollectionEquality().hash(_images),thumbnailUrl,dcId,const DeepCollectionEquality().hash(_specs));
}

@override
String toString() {
    return 'ProductCacheDto(id: $id, title: $title, description: $description, brand: $brand, price: $price, oldPrice: $oldPrice, stock: $stock, images: $images, thumbnailUrl: $thumbnailUrl, dcId: $dcId, specs: $specs)';
}


}

/// @nodoc
abstract mixin class _$ProductCacheDtoCopyWith<$Res> implements $ProductCacheDtoCopyWith<$Res> {
  factory _$ProductCacheDtoCopyWith(_ProductCacheDto value, $Res Function(_ProductCacheDto) _then) = __$ProductCacheDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, String title, String description, String? brand, int price, int? oldPrice, int stock, List<String> images, String? thumbnailUrl, String dcId, List<ProductSpecDto> specs
});




}
/// @nodoc
class __$ProductCacheDtoCopyWithImpl<$Res>
    implements _$ProductCacheDtoCopyWith<$Res> {
  __$ProductCacheDtoCopyWithImpl(this._self, this._then);

  final _ProductCacheDto _self;
  final $Res Function(_ProductCacheDto) _then;

/// Create a copy of ProductCacheDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? description = null,Object? brand = freezed,Object? price = null,Object? oldPrice = freezed,Object? stock = null,Object? images = null,Object? thumbnailUrl = freezed,Object? dcId = null,Object? specs = null,}) {
  return _then(_ProductCacheDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,brand: freezed == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as String?,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as int,oldPrice: freezed == oldPrice ? _self.oldPrice : oldPrice // ignore: cast_nullable_to_non_nullable
as int?,stock: null == stock ? _self.stock : stock // ignore: cast_nullable_to_non_nullable
as int,images: null == images ? _self._images : images // ignore: cast_nullable_to_non_nullable
as List<String>,thumbnailUrl: freezed == thumbnailUrl ? _self.thumbnailUrl : thumbnailUrl // ignore: cast_nullable_to_non_nullable
as String?,dcId: null == dcId ? _self.dcId : dcId // ignore: cast_nullable_to_non_nullable
as String,specs: null == specs ? _self._specs : specs // ignore: cast_nullable_to_non_nullable
as List<ProductSpecDto>,
  ));
}


}

// dart format on
