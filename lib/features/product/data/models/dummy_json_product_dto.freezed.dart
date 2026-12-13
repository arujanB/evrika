// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dummy_json_product_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DummyJsonProductDto {

 int get id; String get title; String get description; String get category; double get price; double get discountPercentage; int get stock; String? get brand; String? get sku; num? get weight; DummyJsonDimensionsDto? get dimensions; String? get warrantyInformation; String? get thumbnail; List<String> get images;
/// Create a copy of DummyJsonProductDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DummyJsonProductDtoCopyWith<DummyJsonProductDto> get copyWith => _$DummyJsonProductDtoCopyWithImpl<DummyJsonProductDto>(this as DummyJsonProductDto, _$identity);

  /// Serializes this DummyJsonProductDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DummyJsonProductDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DummyJsonProductDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.discountPercentage, _this.discountPercentage) || other.discountPercentage == _this.discountPercentage)&&(identical(other.stock, _this.stock) || other.stock == _this.stock)&&(identical(other.brand, _this.brand) || other.brand == _this.brand)&&(identical(other.sku, _this.sku) || other.sku == _this.sku)&&(identical(other.weight, _this.weight) || other.weight == _this.weight)&&(identical(other.dimensions, _this.dimensions) || other.dimensions == _this.dimensions)&&(identical(other.warrantyInformation, _this.warrantyInformation) || other.warrantyInformation == _this.warrantyInformation)&&(identical(other.thumbnail, _this.thumbnail) || other.thumbnail == _this.thumbnail)&&const DeepCollectionEquality().equals(other.images, _this.images));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DummyJsonProductDto;
  return Object.hash(runtimeType,_this.id,_this.title,_this.description,_this.category,_this.price,_this.discountPercentage,_this.stock,_this.brand,_this.sku,_this.weight,_this.dimensions,_this.warrantyInformation,_this.thumbnail,const DeepCollectionEquality().hash(_this.images));
}

@override
String toString() {
  final _this = this as DummyJsonProductDto;
  return 'DummyJsonProductDto(id: ${_this.id}, title: ${_this.title}, description: ${_this.description}, category: ${_this.category}, price: ${_this.price}, discountPercentage: ${_this.discountPercentage}, stock: ${_this.stock}, brand: ${_this.brand}, sku: ${_this.sku}, weight: ${_this.weight}, dimensions: ${_this.dimensions}, warrantyInformation: ${_this.warrantyInformation}, thumbnail: ${_this.thumbnail}, images: ${_this.images})';
}


}

/// @nodoc
abstract mixin class $DummyJsonProductDtoCopyWith<$Res>  {
  factory $DummyJsonProductDtoCopyWith(DummyJsonProductDto value, $Res Function(DummyJsonProductDto) _then) = _$DummyJsonProductDtoCopyWithImpl;
@useResult
$Res call({
 int id, String title, String description, String category, double price, double discountPercentage, int stock, String? brand, String? sku, num? weight, DummyJsonDimensionsDto? dimensions, String? warrantyInformation, String? thumbnail, List<String> images
});


$DummyJsonDimensionsDtoCopyWith<$Res>? get dimensions;

}
/// @nodoc
class _$DummyJsonProductDtoCopyWithImpl<$Res>
    implements $DummyJsonProductDtoCopyWith<$Res> {
  _$DummyJsonProductDtoCopyWithImpl(this._self, this._then);

  final DummyJsonProductDto _self;
  final $Res Function(DummyJsonProductDto) _then;

/// Create a copy of DummyJsonProductDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? description = null,Object? category = null,Object? price = null,Object? discountPercentage = null,Object? stock = null,Object? brand = freezed,Object? sku = freezed,Object? weight = freezed,Object? dimensions = freezed,Object? warrantyInformation = freezed,Object? thumbnail = freezed,Object? images = null,}) {
  return _then(DummyJsonProductDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,discountPercentage: null == discountPercentage ? _self.discountPercentage : discountPercentage // ignore: cast_nullable_to_non_nullable
as double,stock: null == stock ? _self.stock : stock // ignore: cast_nullable_to_non_nullable
as int,brand: freezed == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as String?,sku: freezed == sku ? _self.sku : sku // ignore: cast_nullable_to_non_nullable
as String?,weight: freezed == weight ? _self.weight : weight // ignore: cast_nullable_to_non_nullable
as num?,dimensions: freezed == dimensions ? _self.dimensions : dimensions // ignore: cast_nullable_to_non_nullable
as DummyJsonDimensionsDto?,warrantyInformation: freezed == warrantyInformation ? _self.warrantyInformation : warrantyInformation // ignore: cast_nullable_to_non_nullable
as String?,thumbnail: freezed == thumbnail ? _self.thumbnail : thumbnail // ignore: cast_nullable_to_non_nullable
as String?,images: null == images ? _self.images : images // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}
/// Create a copy of DummyJsonProductDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DummyJsonDimensionsDtoCopyWith<$Res>? get dimensions {
    if (_self.dimensions == null) {
    return null;
  }

  return $DummyJsonDimensionsDtoCopyWith<$Res>(_self.dimensions!, (value) {
    return _then(_self.copyWith(dimensions: value));
  });
}
}


/// Adds pattern-matching-related methods to [DummyJsonProductDto].
extension DummyJsonProductDtoPatterns on DummyJsonProductDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DummyJsonProductDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DummyJsonProductDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DummyJsonProductDto value)  $default,){
final _that = this;
switch (_that) {
case _DummyJsonProductDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DummyJsonProductDto value)?  $default,){
final _that = this;
switch (_that) {
case _DummyJsonProductDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String title,  String description,  String category,  double price,  double discountPercentage,  int stock,  String? brand,  String? sku,  num? weight,  DummyJsonDimensionsDto? dimensions,  String? warrantyInformation,  String? thumbnail,  List<String> images)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DummyJsonProductDto() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.category,_that.price,_that.discountPercentage,_that.stock,_that.brand,_that.sku,_that.weight,_that.dimensions,_that.warrantyInformation,_that.thumbnail,_that.images);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String title,  String description,  String category,  double price,  double discountPercentage,  int stock,  String? brand,  String? sku,  num? weight,  DummyJsonDimensionsDto? dimensions,  String? warrantyInformation,  String? thumbnail,  List<String> images)  $default,) {final _that = this;
switch (_that) {
case _DummyJsonProductDto():
return $default(_that.id,_that.title,_that.description,_that.category,_that.price,_that.discountPercentage,_that.stock,_that.brand,_that.sku,_that.weight,_that.dimensions,_that.warrantyInformation,_that.thumbnail,_that.images);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String title,  String description,  String category,  double price,  double discountPercentage,  int stock,  String? brand,  String? sku,  num? weight,  DummyJsonDimensionsDto? dimensions,  String? warrantyInformation,  String? thumbnail,  List<String> images)?  $default,) {final _that = this;
switch (_that) {
case _DummyJsonProductDto() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.category,_that.price,_that.discountPercentage,_that.stock,_that.brand,_that.sku,_that.weight,_that.dimensions,_that.warrantyInformation,_that.thumbnail,_that.images);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DummyJsonProductDto implements DummyJsonProductDto {
  const _DummyJsonProductDto({required this.id, this.title = '', this.description = '', this.category = '', this.price = 0, this.discountPercentage = 0, this.stock = 0, this.brand, this.sku, this.weight, this.dimensions, this.warrantyInformation, this.thumbnail,  List<String> images = const <String>[]}): _images = images;
  factory _DummyJsonProductDto.fromJson(Map<String, dynamic> json) => _$DummyJsonProductDtoFromJson(json);

@override final  int id;
@override@JsonKey() final  String title;
@override@JsonKey() final  String description;
@override@JsonKey() final  String category;
@override@JsonKey() final  double price;
@override@JsonKey() final  double discountPercentage;
@override@JsonKey() final  int stock;
@override final  String? brand;
@override final  String? sku;
@override final  num? weight;
@override final  DummyJsonDimensionsDto? dimensions;
@override final  String? warrantyInformation;
@override final  String? thumbnail;
 final  List<String> _images;
@override@JsonKey() List<String> get images {
  if (_images is EqualUnmodifiableListView) return _images;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_images);
}


/// Create a copy of DummyJsonProductDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DummyJsonProductDtoCopyWith<_DummyJsonProductDto> get copyWith => __$DummyJsonProductDtoCopyWithImpl<_DummyJsonProductDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DummyJsonProductDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DummyJsonProductDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.category, category) || other.category == category)&&(identical(other.price, price) || other.price == price)&&(identical(other.discountPercentage, discountPercentage) || other.discountPercentage == discountPercentage)&&(identical(other.stock, stock) || other.stock == stock)&&(identical(other.brand, brand) || other.brand == brand)&&(identical(other.sku, sku) || other.sku == sku)&&(identical(other.weight, weight) || other.weight == weight)&&(identical(other.dimensions, dimensions) || other.dimensions == dimensions)&&(identical(other.warrantyInformation, warrantyInformation) || other.warrantyInformation == warrantyInformation)&&(identical(other.thumbnail, thumbnail) || other.thumbnail == thumbnail)&&const DeepCollectionEquality().equals(other.images, _images));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,description,category,price,discountPercentage,stock,brand,sku,weight,dimensions,warrantyInformation,thumbnail,const DeepCollectionEquality().hash(_images));
}

@override
String toString() {
    return 'DummyJsonProductDto(id: $id, title: $title, description: $description, category: $category, price: $price, discountPercentage: $discountPercentage, stock: $stock, brand: $brand, sku: $sku, weight: $weight, dimensions: $dimensions, warrantyInformation: $warrantyInformation, thumbnail: $thumbnail, images: $images)';
}


}

/// @nodoc
abstract mixin class _$DummyJsonProductDtoCopyWith<$Res> implements $DummyJsonProductDtoCopyWith<$Res> {
  factory _$DummyJsonProductDtoCopyWith(_DummyJsonProductDto value, $Res Function(_DummyJsonProductDto) _then) = __$DummyJsonProductDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, String title, String description, String category, double price, double discountPercentage, int stock, String? brand, String? sku, num? weight, DummyJsonDimensionsDto? dimensions, String? warrantyInformation, String? thumbnail, List<String> images
});


@override $DummyJsonDimensionsDtoCopyWith<$Res>? get dimensions;

}
/// @nodoc
class __$DummyJsonProductDtoCopyWithImpl<$Res>
    implements _$DummyJsonProductDtoCopyWith<$Res> {
  __$DummyJsonProductDtoCopyWithImpl(this._self, this._then);

  final _DummyJsonProductDto _self;
  final $Res Function(_DummyJsonProductDto) _then;

/// Create a copy of DummyJsonProductDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? description = null,Object? category = null,Object? price = null,Object? discountPercentage = null,Object? stock = null,Object? brand = freezed,Object? sku = freezed,Object? weight = freezed,Object? dimensions = freezed,Object? warrantyInformation = freezed,Object? thumbnail = freezed,Object? images = null,}) {
  return _then(_DummyJsonProductDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,discountPercentage: null == discountPercentage ? _self.discountPercentage : discountPercentage // ignore: cast_nullable_to_non_nullable
as double,stock: null == stock ? _self.stock : stock // ignore: cast_nullable_to_non_nullable
as int,brand: freezed == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as String?,sku: freezed == sku ? _self.sku : sku // ignore: cast_nullable_to_non_nullable
as String?,weight: freezed == weight ? _self.weight : weight // ignore: cast_nullable_to_non_nullable
as num?,dimensions: freezed == dimensions ? _self.dimensions : dimensions // ignore: cast_nullable_to_non_nullable
as DummyJsonDimensionsDto?,warrantyInformation: freezed == warrantyInformation ? _self.warrantyInformation : warrantyInformation // ignore: cast_nullable_to_non_nullable
as String?,thumbnail: freezed == thumbnail ? _self.thumbnail : thumbnail // ignore: cast_nullable_to_non_nullable
as String?,images: null == images ? _self._images : images // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

/// Create a copy of DummyJsonProductDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DummyJsonDimensionsDtoCopyWith<$Res>? get dimensions {
    if (_self.dimensions == null) {
    return null;
  }

  return $DummyJsonDimensionsDtoCopyWith<$Res>(_self.dimensions!, (value) {
    return _then(_self.copyWith(dimensions: value));
  });
}
}


/// @nodoc
mixin _$DummyJsonDimensionsDto {

 double get width; double get height; double get depth;
/// Create a copy of DummyJsonDimensionsDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DummyJsonDimensionsDtoCopyWith<DummyJsonDimensionsDto> get copyWith => _$DummyJsonDimensionsDtoCopyWithImpl<DummyJsonDimensionsDto>(this as DummyJsonDimensionsDto, _$identity);

  /// Serializes this DummyJsonDimensionsDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DummyJsonDimensionsDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DummyJsonDimensionsDto&&(identical(other.width, _this.width) || other.width == _this.width)&&(identical(other.height, _this.height) || other.height == _this.height)&&(identical(other.depth, _this.depth) || other.depth == _this.depth));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DummyJsonDimensionsDto;
  return Object.hash(runtimeType,_this.width,_this.height,_this.depth);
}

@override
String toString() {
  final _this = this as DummyJsonDimensionsDto;
  return 'DummyJsonDimensionsDto(width: ${_this.width}, height: ${_this.height}, depth: ${_this.depth})';
}


}

/// @nodoc
abstract mixin class $DummyJsonDimensionsDtoCopyWith<$Res>  {
  factory $DummyJsonDimensionsDtoCopyWith(DummyJsonDimensionsDto value, $Res Function(DummyJsonDimensionsDto) _then) = _$DummyJsonDimensionsDtoCopyWithImpl;
@useResult
$Res call({
 double width, double height, double depth
});




}
/// @nodoc
class _$DummyJsonDimensionsDtoCopyWithImpl<$Res>
    implements $DummyJsonDimensionsDtoCopyWith<$Res> {
  _$DummyJsonDimensionsDtoCopyWithImpl(this._self, this._then);

  final DummyJsonDimensionsDto _self;
  final $Res Function(DummyJsonDimensionsDto) _then;

/// Create a copy of DummyJsonDimensionsDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? width = null,Object? height = null,Object? depth = null,}) {
  return _then(DummyJsonDimensionsDto(
width: null == width ? _self.width : width // ignore: cast_nullable_to_non_nullable
as double,height: null == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as double,depth: null == depth ? _self.depth : depth // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [DummyJsonDimensionsDto].
extension DummyJsonDimensionsDtoPatterns on DummyJsonDimensionsDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DummyJsonDimensionsDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DummyJsonDimensionsDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DummyJsonDimensionsDto value)  $default,){
final _that = this;
switch (_that) {
case _DummyJsonDimensionsDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DummyJsonDimensionsDto value)?  $default,){
final _that = this;
switch (_that) {
case _DummyJsonDimensionsDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double width,  double height,  double depth)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DummyJsonDimensionsDto() when $default != null:
return $default(_that.width,_that.height,_that.depth);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double width,  double height,  double depth)  $default,) {final _that = this;
switch (_that) {
case _DummyJsonDimensionsDto():
return $default(_that.width,_that.height,_that.depth);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double width,  double height,  double depth)?  $default,) {final _that = this;
switch (_that) {
case _DummyJsonDimensionsDto() when $default != null:
return $default(_that.width,_that.height,_that.depth);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DummyJsonDimensionsDto implements DummyJsonDimensionsDto {
  const _DummyJsonDimensionsDto({this.width = 0, this.height = 0, this.depth = 0});
  factory _DummyJsonDimensionsDto.fromJson(Map<String, dynamic> json) => _$DummyJsonDimensionsDtoFromJson(json);

@override@JsonKey() final  double width;
@override@JsonKey() final  double height;
@override@JsonKey() final  double depth;

/// Create a copy of DummyJsonDimensionsDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DummyJsonDimensionsDtoCopyWith<_DummyJsonDimensionsDto> get copyWith => __$DummyJsonDimensionsDtoCopyWithImpl<_DummyJsonDimensionsDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DummyJsonDimensionsDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DummyJsonDimensionsDto&&(identical(other.width, width) || other.width == width)&&(identical(other.height, height) || other.height == height)&&(identical(other.depth, depth) || other.depth == depth));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,width,height,depth);
}

@override
String toString() {
    return 'DummyJsonDimensionsDto(width: $width, height: $height, depth: $depth)';
}


}

/// @nodoc
abstract mixin class _$DummyJsonDimensionsDtoCopyWith<$Res> implements $DummyJsonDimensionsDtoCopyWith<$Res> {
  factory _$DummyJsonDimensionsDtoCopyWith(_DummyJsonDimensionsDto value, $Res Function(_DummyJsonDimensionsDto) _then) = __$DummyJsonDimensionsDtoCopyWithImpl;
@override @useResult
$Res call({
 double width, double height, double depth
});




}
/// @nodoc
class __$DummyJsonDimensionsDtoCopyWithImpl<$Res>
    implements _$DummyJsonDimensionsDtoCopyWith<$Res> {
  __$DummyJsonDimensionsDtoCopyWithImpl(this._self, this._then);

  final _DummyJsonDimensionsDto _self;
  final $Res Function(_DummyJsonDimensionsDto) _then;

/// Create a copy of DummyJsonDimensionsDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? width = null,Object? height = null,Object? depth = null,}) {
  return _then(_DummyJsonDimensionsDto(
width: null == width ? _self.width : width // ignore: cast_nullable_to_non_nullable
as double,height: null == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as double,depth: null == depth ? _self.depth : depth // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
