// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'banner_data_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BannerDataDto {

 String get id; String get imageUrl; String? get link; int get order;
/// Create a copy of BannerDataDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BannerDataDtoCopyWith<BannerDataDto> get copyWith => _$BannerDataDtoCopyWithImpl<BannerDataDto>(this as BannerDataDto, _$identity);

  /// Serializes this BannerDataDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BannerDataDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BannerDataDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.imageUrl, _this.imageUrl) || other.imageUrl == _this.imageUrl)&&(identical(other.link, _this.link) || other.link == _this.link)&&(identical(other.order, _this.order) || other.order == _this.order));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BannerDataDto;
  return Object.hash(runtimeType,_this.id,_this.imageUrl,_this.link,_this.order);
}

@override
String toString() {
  final _this = this as BannerDataDto;
  return 'BannerDataDto(id: ${_this.id}, imageUrl: ${_this.imageUrl}, link: ${_this.link}, order: ${_this.order})';
}


}

/// @nodoc
abstract mixin class $BannerDataDtoCopyWith<$Res>  {
  factory $BannerDataDtoCopyWith(BannerDataDto value, $Res Function(BannerDataDto) _then) = _$BannerDataDtoCopyWithImpl;
@useResult
$Res call({
 String id, String imageUrl, String? link, int order
});




}
/// @nodoc
class _$BannerDataDtoCopyWithImpl<$Res>
    implements $BannerDataDtoCopyWith<$Res> {
  _$BannerDataDtoCopyWithImpl(this._self, this._then);

  final BannerDataDto _self;
  final $Res Function(BannerDataDto) _then;

/// Create a copy of BannerDataDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? imageUrl = null,Object? link = freezed,Object? order = null,}) {
  return _then(BannerDataDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,imageUrl: null == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String,link: freezed == link ? _self.link : link // ignore: cast_nullable_to_non_nullable
as String?,order: null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [BannerDataDto].
extension BannerDataDtoPatterns on BannerDataDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BannerDataDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BannerDataDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BannerDataDto value)  $default,){
final _that = this;
switch (_that) {
case _BannerDataDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BannerDataDto value)?  $default,){
final _that = this;
switch (_that) {
case _BannerDataDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String imageUrl,  String? link,  int order)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BannerDataDto() when $default != null:
return $default(_that.id,_that.imageUrl,_that.link,_that.order);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String imageUrl,  String? link,  int order)  $default,) {final _that = this;
switch (_that) {
case _BannerDataDto():
return $default(_that.id,_that.imageUrl,_that.link,_that.order);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String imageUrl,  String? link,  int order)?  $default,) {final _that = this;
switch (_that) {
case _BannerDataDto() when $default != null:
return $default(_that.id,_that.imageUrl,_that.link,_that.order);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BannerDataDto implements BannerDataDto {
  const _BannerDataDto({this.id = '', this.imageUrl = '', this.link, this.order = 0});
  factory _BannerDataDto.fromJson(Map<String, dynamic> json) => _$BannerDataDtoFromJson(json);

@override@JsonKey() final  String id;
@override@JsonKey() final  String imageUrl;
@override final  String? link;
@override@JsonKey() final  int order;

/// Create a copy of BannerDataDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BannerDataDtoCopyWith<_BannerDataDto> get copyWith => __$BannerDataDtoCopyWithImpl<_BannerDataDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BannerDataDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BannerDataDto&&(identical(other.id, id) || other.id == id)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.link, link) || other.link == link)&&(identical(other.order, order) || other.order == order));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,imageUrl,link,order);
}

@override
String toString() {
    return 'BannerDataDto(id: $id, imageUrl: $imageUrl, link: $link, order: $order)';
}


}

/// @nodoc
abstract mixin class _$BannerDataDtoCopyWith<$Res> implements $BannerDataDtoCopyWith<$Res> {
  factory _$BannerDataDtoCopyWith(_BannerDataDto value, $Res Function(_BannerDataDto) _then) = __$BannerDataDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String imageUrl, String? link, int order
});




}
/// @nodoc
class __$BannerDataDtoCopyWithImpl<$Res>
    implements _$BannerDataDtoCopyWith<$Res> {
  __$BannerDataDtoCopyWithImpl(this._self, this._then);

  final _BannerDataDto _self;
  final $Res Function(_BannerDataDto) _then;

/// Create a copy of BannerDataDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? imageUrl = null,Object? link = freezed,Object? order = null,}) {
  return _then(_BannerDataDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,imageUrl: null == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String,link: freezed == link ? _self.link : link // ignore: cast_nullable_to_non_nullable
as String?,order: null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
