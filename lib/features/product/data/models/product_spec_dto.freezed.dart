// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_spec_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProductSpecDto {

 String get key; String get value;
/// Create a copy of ProductSpecDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductSpecDtoCopyWith<ProductSpecDto> get copyWith => _$ProductSpecDtoCopyWithImpl<ProductSpecDto>(this as ProductSpecDto, _$identity);

  /// Serializes this ProductSpecDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ProductSpecDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductSpecDto&&(identical(other.key, _this.key) || other.key == _this.key)&&(identical(other.value, _this.value) || other.value == _this.value));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ProductSpecDto;
  return Object.hash(runtimeType,_this.key,_this.value);
}

@override
String toString() {
  final _this = this as ProductSpecDto;
  return 'ProductSpecDto(key: ${_this.key}, value: ${_this.value})';
}


}

/// @nodoc
abstract mixin class $ProductSpecDtoCopyWith<$Res>  {
  factory $ProductSpecDtoCopyWith(ProductSpecDto value, $Res Function(ProductSpecDto) _then) = _$ProductSpecDtoCopyWithImpl;
@useResult
$Res call({
 String key, String value
});




}
/// @nodoc
class _$ProductSpecDtoCopyWithImpl<$Res>
    implements $ProductSpecDtoCopyWith<$Res> {
  _$ProductSpecDtoCopyWithImpl(this._self, this._then);

  final ProductSpecDto _self;
  final $Res Function(ProductSpecDto) _then;

/// Create a copy of ProductSpecDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? key = null,Object? value = null,}) {
  return _then(ProductSpecDto(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductSpecDto].
extension ProductSpecDtoPatterns on ProductSpecDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductSpecDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductSpecDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductSpecDto value)  $default,){
final _that = this;
switch (_that) {
case _ProductSpecDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductSpecDto value)?  $default,){
final _that = this;
switch (_that) {
case _ProductSpecDto() when $default != null:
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
case _ProductSpecDto() when $default != null:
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
case _ProductSpecDto():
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
case _ProductSpecDto() when $default != null:
return $default(_that.key,_that.value);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProductSpecDto implements ProductSpecDto {
  const _ProductSpecDto({required this.key, required this.value});
  factory _ProductSpecDto.fromJson(Map<String, dynamic> json) => _$ProductSpecDtoFromJson(json);

@override final  String key;
@override final  String value;

/// Create a copy of ProductSpecDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductSpecDtoCopyWith<_ProductSpecDto> get copyWith => __$ProductSpecDtoCopyWithImpl<_ProductSpecDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductSpecDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductSpecDto&&(identical(other.key, key) || other.key == key)&&(identical(other.value, value) || other.value == value));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,key,value);
}

@override
String toString() {
    return 'ProductSpecDto(key: $key, value: $value)';
}


}

/// @nodoc
abstract mixin class _$ProductSpecDtoCopyWith<$Res> implements $ProductSpecDtoCopyWith<$Res> {
  factory _$ProductSpecDtoCopyWith(_ProductSpecDto value, $Res Function(_ProductSpecDto) _then) = __$ProductSpecDtoCopyWithImpl;
@override @useResult
$Res call({
 String key, String value
});




}
/// @nodoc
class __$ProductSpecDtoCopyWithImpl<$Res>
    implements _$ProductSpecDtoCopyWith<$Res> {
  __$ProductSpecDtoCopyWithImpl(this._self, this._then);

  final _ProductSpecDto _self;
  final $Res Function(_ProductSpecDto) _then;

/// Create a copy of ProductSpecDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? key = null,Object? value = null,}) {
  return _then(_ProductSpecDto(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
