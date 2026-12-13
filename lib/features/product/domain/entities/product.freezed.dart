// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProductSpec {

 String get key; String get value;
/// Create a copy of ProductSpec
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductSpecCopyWith<ProductSpec> get copyWith => _$ProductSpecCopyWithImpl<ProductSpec>(this as ProductSpec, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ProductSpec;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductSpec&&(identical(other.key, _this.key) || other.key == _this.key)&&(identical(other.value, _this.value) || other.value == _this.value));
}


@override
int get hashCode {
  final _this = this as ProductSpec;
  return Object.hash(runtimeType,_this.key,_this.value);
}

@override
String toString() {
  final _this = this as ProductSpec;
  return 'ProductSpec(key: ${_this.key}, value: ${_this.value})';
}


}

/// @nodoc
abstract mixin class $ProductSpecCopyWith<$Res>  {
  factory $ProductSpecCopyWith(ProductSpec value, $Res Function(ProductSpec) _then) = _$ProductSpecCopyWithImpl;
@useResult
$Res call({
 String key, String value
});




}
/// @nodoc
class _$ProductSpecCopyWithImpl<$Res>
    implements $ProductSpecCopyWith<$Res> {
  _$ProductSpecCopyWithImpl(this._self, this._then);

  final ProductSpec _self;
  final $Res Function(ProductSpec) _then;

/// Create a copy of ProductSpec
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? key = null,Object? value = null,}) {
  return _then(ProductSpec(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductSpec].
extension ProductSpecPatterns on ProductSpec {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductSpec value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductSpec() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductSpec value)  $default,){
final _that = this;
switch (_that) {
case _ProductSpec():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductSpec value)?  $default,){
final _that = this;
switch (_that) {
case _ProductSpec() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String key,  String value)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductSpec() when $default != null:
return $default(_that.key,_that.value);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String key,  String value)  $default,) {final _that = this;
switch (_that) {
case _ProductSpec():
return $default(_that.key,_that.value);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String key,  String value)?  $default,) {final _that = this;
switch (_that) {
case _ProductSpec() when $default != null:
return $default(_that.key,_that.value);case _:
  return null;

}
}

}

/// @nodoc


class _ProductSpec implements ProductSpec {
  const _ProductSpec({required this.key, required this.value});
  

@override final  String key;
@override final  String value;

/// Create a copy of ProductSpec
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductSpecCopyWith<_ProductSpec> get copyWith => __$ProductSpecCopyWithImpl<_ProductSpec>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductSpec&&(identical(other.key, key) || other.key == key)&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode {
    return Object.hash(runtimeType,key,value);
}

@override
String toString() {
    return 'ProductSpec(key: $key, value: $value)';
}


}

/// @nodoc
abstract mixin class _$ProductSpecCopyWith<$Res> implements $ProductSpecCopyWith<$Res> {
  factory _$ProductSpecCopyWith(_ProductSpec value, $Res Function(_ProductSpec) _then) = __$ProductSpecCopyWithImpl;
@override @useResult
$Res call({
 String key, String value
});




}
/// @nodoc
class __$ProductSpecCopyWithImpl<$Res>
    implements _$ProductSpecCopyWith<$Res> {
  __$ProductSpecCopyWithImpl(this._self, this._then);

  final _ProductSpec _self;
  final $Res Function(_ProductSpec) _then;

/// Create a copy of ProductSpec
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? key = null,Object? value = null,}) {
  return _then(_ProductSpec(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$Product {

 int get id; String get title; String get description; String? get brand; int get price;/// Цена до скидки. `null` — скидки нет.
 int? get oldPrice; int get stock; List<String> get images;/// Фото для списка. `null` — фото нет, UI покажет заглушку.
 String? get thumbnailUrl;/// Распределительный центр, с которого товар отгружается.
 String get dcId; List<ProductSpec> get specs;
/// Create a copy of Product
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductCopyWith<Product> get copyWith => _$ProductCopyWithImpl<Product>(this as Product, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Product;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Product&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.brand, _this.brand) || other.brand == _this.brand)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.oldPrice, _this.oldPrice) || other.oldPrice == _this.oldPrice)&&(identical(other.stock, _this.stock) || other.stock == _this.stock)&&const DeepCollectionEquality().equals(other.images, _this.images)&&(identical(other.thumbnailUrl, _this.thumbnailUrl) || other.thumbnailUrl == _this.thumbnailUrl)&&(identical(other.dcId, _this.dcId) || other.dcId == _this.dcId)&&const DeepCollectionEquality().equals(other.specs, _this.specs));
}


@override
int get hashCode {
  final _this = this as Product;
  return Object.hash(runtimeType,_this.id,_this.title,_this.description,_this.brand,_this.price,_this.oldPrice,_this.stock,const DeepCollectionEquality().hash(_this.images),_this.thumbnailUrl,_this.dcId,const DeepCollectionEquality().hash(_this.specs));
}

@override
String toString() {
  final _this = this as Product;
  return 'Product(id: ${_this.id}, title: ${_this.title}, description: ${_this.description}, brand: ${_this.brand}, price: ${_this.price}, oldPrice: ${_this.oldPrice}, stock: ${_this.stock}, images: ${_this.images}, thumbnailUrl: ${_this.thumbnailUrl}, dcId: ${_this.dcId}, specs: ${_this.specs})';
}


}

/// @nodoc
abstract mixin class $ProductCopyWith<$Res>  {
  factory $ProductCopyWith(Product value, $Res Function(Product) _then) = _$ProductCopyWithImpl;
@useResult
$Res call({
 int id, String title, String description, String? brand, int price, int? oldPrice, int stock, List<String> images, String? thumbnailUrl, String dcId, List<ProductSpec> specs
});




}
/// @nodoc
class _$ProductCopyWithImpl<$Res>
    implements $ProductCopyWith<$Res> {
  _$ProductCopyWithImpl(this._self, this._then);

  final Product _self;
  final $Res Function(Product) _then;

/// Create a copy of Product
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? description = null,Object? brand = freezed,Object? price = null,Object? oldPrice = freezed,Object? stock = null,Object? images = null,Object? thumbnailUrl = freezed,Object? dcId = null,Object? specs = null,}) {
  return _then(Product(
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
as List<ProductSpec>,
  ));
}

}


/// Adds pattern-matching-related methods to [Product].
extension ProductPatterns on Product {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Product value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Product() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Product value)  $default,){
final _that = this;
switch (_that) {
case _Product():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Product value)?  $default,){
final _that = this;
switch (_that) {
case _Product() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String title,  String description,  String? brand,  int price,  int? oldPrice,  int stock,  List<String> images,  String? thumbnailUrl,  String dcId,  List<ProductSpec> specs)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Product() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String title,  String description,  String? brand,  int price,  int? oldPrice,  int stock,  List<String> images,  String? thumbnailUrl,  String dcId,  List<ProductSpec> specs)  $default,) {final _that = this;
switch (_that) {
case _Product():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String title,  String description,  String? brand,  int price,  int? oldPrice,  int stock,  List<String> images,  String? thumbnailUrl,  String dcId,  List<ProductSpec> specs)?  $default,) {final _that = this;
switch (_that) {
case _Product() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.brand,_that.price,_that.oldPrice,_that.stock,_that.images,_that.thumbnailUrl,_that.dcId,_that.specs);case _:
  return null;

}
}

}

/// @nodoc


class _Product extends Product {
  const _Product({required this.id, required this.title, this.description = '', this.brand, required this.price, this.oldPrice, required this.stock,  List<String> images = const <String>[], this.thumbnailUrl, required this.dcId,  List<ProductSpec> specs = const <ProductSpec>[]}): _images = images,_specs = specs,super._();
  

@override final  int id;
@override final  String title;
@override@JsonKey() final  String description;
@override final  String? brand;
@override final  int price;
/// Цена до скидки. `null` — скидки нет.
@override final  int? oldPrice;
@override final  int stock;
 final  List<String> _images;
@override@JsonKey() List<String> get images {
  if (_images is EqualUnmodifiableListView) return _images;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_images);
}

/// Фото для списка. `null` — фото нет, UI покажет заглушку.
@override final  String? thumbnailUrl;
/// Распределительный центр, с которого товар отгружается.
@override final  String dcId;
 final  List<ProductSpec> _specs;
@override@JsonKey() List<ProductSpec> get specs {
  if (_specs is EqualUnmodifiableListView) return _specs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_specs);
}


/// Create a copy of Product
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductCopyWith<_Product> get copyWith => __$ProductCopyWithImpl<_Product>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Product&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.brand, brand) || other.brand == brand)&&(identical(other.price, price) || other.price == price)&&(identical(other.oldPrice, oldPrice) || other.oldPrice == oldPrice)&&(identical(other.stock, stock) || other.stock == stock)&&const DeepCollectionEquality().equals(other.images, _images)&&(identical(other.thumbnailUrl, thumbnailUrl) || other.thumbnailUrl == thumbnailUrl)&&(identical(other.dcId, dcId) || other.dcId == dcId)&&const DeepCollectionEquality().equals(other.specs, _specs));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,title,description,brand,price,oldPrice,stock,const DeepCollectionEquality().hash(_images),thumbnailUrl,dcId,const DeepCollectionEquality().hash(_specs));
}

@override
String toString() {
    return 'Product(id: $id, title: $title, description: $description, brand: $brand, price: $price, oldPrice: $oldPrice, stock: $stock, images: $images, thumbnailUrl: $thumbnailUrl, dcId: $dcId, specs: $specs)';
}


}

/// @nodoc
abstract mixin class _$ProductCopyWith<$Res> implements $ProductCopyWith<$Res> {
  factory _$ProductCopyWith(_Product value, $Res Function(_Product) _then) = __$ProductCopyWithImpl;
@override @useResult
$Res call({
 int id, String title, String description, String? brand, int price, int? oldPrice, int stock, List<String> images, String? thumbnailUrl, String dcId, List<ProductSpec> specs
});




}
/// @nodoc
class __$ProductCopyWithImpl<$Res>
    implements _$ProductCopyWith<$Res> {
  __$ProductCopyWithImpl(this._self, this._then);

  final _Product _self;
  final $Res Function(_Product) _then;

/// Create a copy of Product
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? description = null,Object? brand = freezed,Object? price = null,Object? oldPrice = freezed,Object? stock = null,Object? images = null,Object? thumbnailUrl = freezed,Object? dcId = null,Object? specs = null,}) {
  return _then(_Product(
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
as List<ProductSpec>,
  ));
}


}

// dart format on
