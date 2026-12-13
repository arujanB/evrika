// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'category_data_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CategoryDataDto {

 String get id; String get source; String? get slug; int get order;
/// Create a copy of CategoryDataDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategoryDataDtoCopyWith<CategoryDataDto> get copyWith => _$CategoryDataDtoCopyWithImpl<CategoryDataDto>(this as CategoryDataDto, _$identity);

  /// Serializes this CategoryDataDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CategoryDataDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoryDataDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.source, _this.source) || other.source == _this.source)&&(identical(other.slug, _this.slug) || other.slug == _this.slug)&&(identical(other.order, _this.order) || other.order == _this.order));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CategoryDataDto;
  return Object.hash(runtimeType,_this.id,_this.source,_this.slug,_this.order);
}

@override
String toString() {
  final _this = this as CategoryDataDto;
  return 'CategoryDataDto(id: ${_this.id}, source: ${_this.source}, slug: ${_this.slug}, order: ${_this.order})';
}


}

/// @nodoc
abstract mixin class $CategoryDataDtoCopyWith<$Res>  {
  factory $CategoryDataDtoCopyWith(CategoryDataDto value, $Res Function(CategoryDataDto) _then) = _$CategoryDataDtoCopyWithImpl;
@useResult
$Res call({
 String id, String source, String? slug, int order
});




}
/// @nodoc
class _$CategoryDataDtoCopyWithImpl<$Res>
    implements $CategoryDataDtoCopyWith<$Res> {
  _$CategoryDataDtoCopyWithImpl(this._self, this._then);

  final CategoryDataDto _self;
  final $Res Function(CategoryDataDto) _then;

/// Create a copy of CategoryDataDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? source = null,Object? slug = freezed,Object? order = null,}) {
  return _then(CategoryDataDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,slug: freezed == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String?,order: null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CategoryDataDto].
extension CategoryDataDtoPatterns on CategoryDataDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CategoryDataDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CategoryDataDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CategoryDataDto value)  $default,){
final _that = this;
switch (_that) {
case _CategoryDataDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CategoryDataDto value)?  $default,){
final _that = this;
switch (_that) {
case _CategoryDataDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String source,  String? slug,  int order)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CategoryDataDto() when $default != null:
return $default(_that.id,_that.source,_that.slug,_that.order);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String source,  String? slug,  int order)  $default,) {final _that = this;
switch (_that) {
case _CategoryDataDto():
return $default(_that.id,_that.source,_that.slug,_that.order);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String source,  String? slug,  int order)?  $default,) {final _that = this;
switch (_that) {
case _CategoryDataDto() when $default != null:
return $default(_that.id,_that.source,_that.slug,_that.order);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CategoryDataDto implements CategoryDataDto {
  const _CategoryDataDto({required this.id, required this.source, this.slug, this.order = 0});
  factory _CategoryDataDto.fromJson(Map<String, dynamic> json) => _$CategoryDataDtoFromJson(json);

@override final  String id;
@override final  String source;
@override final  String? slug;
@override@JsonKey() final  int order;

/// Create a copy of CategoryDataDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CategoryDataDtoCopyWith<_CategoryDataDto> get copyWith => __$CategoryDataDtoCopyWithImpl<_CategoryDataDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CategoryDataDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CategoryDataDto&&(identical(other.id, id) || other.id == id)&&(identical(other.source, source) || other.source == source)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.order, order) || other.order == order));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,source,slug,order);
}

@override
String toString() {
    return 'CategoryDataDto(id: $id, source: $source, slug: $slug, order: $order)';
}


}

/// @nodoc
abstract mixin class _$CategoryDataDtoCopyWith<$Res> implements $CategoryDataDtoCopyWith<$Res> {
  factory _$CategoryDataDtoCopyWith(_CategoryDataDto value, $Res Function(_CategoryDataDto) _then) = __$CategoryDataDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String source, String? slug, int order
});




}
/// @nodoc
class __$CategoryDataDtoCopyWithImpl<$Res>
    implements _$CategoryDataDtoCopyWith<$Res> {
  __$CategoryDataDtoCopyWithImpl(this._self, this._then);

  final _CategoryDataDto _self;
  final $Res Function(_CategoryDataDto) _then;

/// Create a copy of CategoryDataDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? source = null,Object? slug = freezed,Object? order = null,}) {
  return _then(_CategoryDataDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,slug: freezed == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String?,order: null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
