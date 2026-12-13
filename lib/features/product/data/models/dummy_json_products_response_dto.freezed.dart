// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dummy_json_products_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DummyJsonProductsResponseDto {

 List<DummyJsonProductDto> get products; int get total; int get skip;
/// Create a copy of DummyJsonProductsResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DummyJsonProductsResponseDtoCopyWith<DummyJsonProductsResponseDto> get copyWith => _$DummyJsonProductsResponseDtoCopyWithImpl<DummyJsonProductsResponseDto>(this as DummyJsonProductsResponseDto, _$identity);

  /// Serializes this DummyJsonProductsResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DummyJsonProductsResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DummyJsonProductsResponseDto&&const DeepCollectionEquality().equals(other.products, _this.products)&&(identical(other.total, _this.total) || other.total == _this.total)&&(identical(other.skip, _this.skip) || other.skip == _this.skip));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DummyJsonProductsResponseDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.products),_this.total,_this.skip);
}

@override
String toString() {
  final _this = this as DummyJsonProductsResponseDto;
  return 'DummyJsonProductsResponseDto(products: ${_this.products}, total: ${_this.total}, skip: ${_this.skip})';
}


}

/// @nodoc
abstract mixin class $DummyJsonProductsResponseDtoCopyWith<$Res>  {
  factory $DummyJsonProductsResponseDtoCopyWith(DummyJsonProductsResponseDto value, $Res Function(DummyJsonProductsResponseDto) _then) = _$DummyJsonProductsResponseDtoCopyWithImpl;
@useResult
$Res call({
 List<DummyJsonProductDto> products, int total, int skip
});




}
/// @nodoc
class _$DummyJsonProductsResponseDtoCopyWithImpl<$Res>
    implements $DummyJsonProductsResponseDtoCopyWith<$Res> {
  _$DummyJsonProductsResponseDtoCopyWithImpl(this._self, this._then);

  final DummyJsonProductsResponseDto _self;
  final $Res Function(DummyJsonProductsResponseDto) _then;

/// Create a copy of DummyJsonProductsResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? products = null,Object? total = null,Object? skip = null,}) {
  return _then(DummyJsonProductsResponseDto(
products: null == products ? _self.products : products // ignore: cast_nullable_to_non_nullable
as List<DummyJsonProductDto>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,skip: null == skip ? _self.skip : skip // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [DummyJsonProductsResponseDto].
extension DummyJsonProductsResponseDtoPatterns on DummyJsonProductsResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DummyJsonProductsResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DummyJsonProductsResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DummyJsonProductsResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _DummyJsonProductsResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DummyJsonProductsResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _DummyJsonProductsResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<DummyJsonProductDto> products,  int total,  int skip)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DummyJsonProductsResponseDto() when $default != null:
return $default(_that.products,_that.total,_that.skip);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<DummyJsonProductDto> products,  int total,  int skip)  $default,) {final _that = this;
switch (_that) {
case _DummyJsonProductsResponseDto():
return $default(_that.products,_that.total,_that.skip);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<DummyJsonProductDto> products,  int total,  int skip)?  $default,) {final _that = this;
switch (_that) {
case _DummyJsonProductsResponseDto() when $default != null:
return $default(_that.products,_that.total,_that.skip);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DummyJsonProductsResponseDto implements DummyJsonProductsResponseDto {
  const _DummyJsonProductsResponseDto({ List<DummyJsonProductDto> products = const <DummyJsonProductDto>[], this.total = 0, this.skip = 0}): _products = products;
  factory _DummyJsonProductsResponseDto.fromJson(Map<String, dynamic> json) => _$DummyJsonProductsResponseDtoFromJson(json);

 final  List<DummyJsonProductDto> _products;
@override@JsonKey() List<DummyJsonProductDto> get products {
  if (_products is EqualUnmodifiableListView) return _products;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_products);
}

@override@JsonKey() final  int total;
@override@JsonKey() final  int skip;

/// Create a copy of DummyJsonProductsResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DummyJsonProductsResponseDtoCopyWith<_DummyJsonProductsResponseDto> get copyWith => __$DummyJsonProductsResponseDtoCopyWithImpl<_DummyJsonProductsResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DummyJsonProductsResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DummyJsonProductsResponseDto&&const DeepCollectionEquality().equals(other.products, _products)&&(identical(other.total, total) || other.total == total)&&(identical(other.skip, skip) || other.skip == skip));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_products),total,skip);
}

@override
String toString() {
    return 'DummyJsonProductsResponseDto(products: $products, total: $total, skip: $skip)';
}


}

/// @nodoc
abstract mixin class _$DummyJsonProductsResponseDtoCopyWith<$Res> implements $DummyJsonProductsResponseDtoCopyWith<$Res> {
  factory _$DummyJsonProductsResponseDtoCopyWith(_DummyJsonProductsResponseDto value, $Res Function(_DummyJsonProductsResponseDto) _then) = __$DummyJsonProductsResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 List<DummyJsonProductDto> products, int total, int skip
});




}
/// @nodoc
class __$DummyJsonProductsResponseDtoCopyWithImpl<$Res>
    implements _$DummyJsonProductsResponseDtoCopyWith<$Res> {
  __$DummyJsonProductsResponseDtoCopyWithImpl(this._self, this._then);

  final _DummyJsonProductsResponseDto _self;
  final $Res Function(_DummyJsonProductsResponseDto) _then;

/// Create a copy of DummyJsonProductsResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? products = null,Object? total = null,Object? skip = null,}) {
  return _then(_DummyJsonProductsResponseDto(
products: null == products ? _self._products : products // ignore: cast_nullable_to_non_nullable
as List<DummyJsonProductDto>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,skip: null == skip ? _self.skip : skip // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
