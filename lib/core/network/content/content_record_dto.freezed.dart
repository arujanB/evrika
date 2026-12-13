// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'content_record_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ContentRecordDto {

 String get id; String get type; String get key; Map<String, dynamic> get data;
/// Create a copy of ContentRecordDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ContentRecordDtoCopyWith<ContentRecordDto> get copyWith => _$ContentRecordDtoCopyWithImpl<ContentRecordDto>(this as ContentRecordDto, _$identity);

  /// Serializes this ContentRecordDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ContentRecordDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ContentRecordDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.key, _this.key) || other.key == _this.key)&&const DeepCollectionEquality().equals(other.data, _this.data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ContentRecordDto;
  return Object.hash(runtimeType,_this.id,_this.type,_this.key,const DeepCollectionEquality().hash(_this.data));
}

@override
String toString() {
  final _this = this as ContentRecordDto;
  return 'ContentRecordDto(id: ${_this.id}, type: ${_this.type}, key: ${_this.key}, data: ${_this.data})';
}


}

/// @nodoc
abstract mixin class $ContentRecordDtoCopyWith<$Res>  {
  factory $ContentRecordDtoCopyWith(ContentRecordDto value, $Res Function(ContentRecordDto) _then) = _$ContentRecordDtoCopyWithImpl;
@useResult
$Res call({
 String id, String type, String key, Map<String, dynamic> data
});




}
/// @nodoc
class _$ContentRecordDtoCopyWithImpl<$Res>
    implements $ContentRecordDtoCopyWith<$Res> {
  _$ContentRecordDtoCopyWithImpl(this._self, this._then);

  final ContentRecordDto _self;
  final $Res Function(ContentRecordDto) _then;

/// Create a copy of ContentRecordDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? type = null,Object? key = null,Object? data = null,}) {
  return _then(ContentRecordDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [ContentRecordDto].
extension ContentRecordDtoPatterns on ContentRecordDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ContentRecordDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ContentRecordDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ContentRecordDto value)  $default,){
final _that = this;
switch (_that) {
case _ContentRecordDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ContentRecordDto value)?  $default,){
final _that = this;
switch (_that) {
case _ContentRecordDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String type,  String key,  Map<String, dynamic> data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ContentRecordDto() when $default != null:
return $default(_that.id,_that.type,_that.key,_that.data);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String type,  String key,  Map<String, dynamic> data)  $default,) {final _that = this;
switch (_that) {
case _ContentRecordDto():
return $default(_that.id,_that.type,_that.key,_that.data);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String type,  String key,  Map<String, dynamic> data)?  $default,) {final _that = this;
switch (_that) {
case _ContentRecordDto() when $default != null:
return $default(_that.id,_that.type,_that.key,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ContentRecordDto implements ContentRecordDto {
  const _ContentRecordDto({this.id = '', required this.type, this.key = '',  Map<String, dynamic> data = const <String, dynamic>{}}): _data = data;
  factory _ContentRecordDto.fromJson(Map<String, dynamic> json) => _$ContentRecordDtoFromJson(json);

@override@JsonKey() final  String id;
@override final  String type;
@override@JsonKey() final  String key;
 final  Map<String, dynamic> _data;
@override@JsonKey() Map<String, dynamic> get data {
  if (_data is EqualUnmodifiableMapView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_data);
}


/// Create a copy of ContentRecordDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ContentRecordDtoCopyWith<_ContentRecordDto> get copyWith => __$ContentRecordDtoCopyWithImpl<_ContentRecordDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ContentRecordDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ContentRecordDto&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.key, key) || other.key == key)&&const DeepCollectionEquality().equals(other.data, _data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,type,key,const DeepCollectionEquality().hash(_data));
}

@override
String toString() {
    return 'ContentRecordDto(id: $id, type: $type, key: $key, data: $data)';
}


}

/// @nodoc
abstract mixin class _$ContentRecordDtoCopyWith<$Res> implements $ContentRecordDtoCopyWith<$Res> {
  factory _$ContentRecordDtoCopyWith(_ContentRecordDto value, $Res Function(_ContentRecordDto) _then) = __$ContentRecordDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String type, String key, Map<String, dynamic> data
});




}
/// @nodoc
class __$ContentRecordDtoCopyWithImpl<$Res>
    implements _$ContentRecordDtoCopyWith<$Res> {
  __$ContentRecordDtoCopyWithImpl(this._self, this._then);

  final _ContentRecordDto _self;
  final $Res Function(_ContentRecordDto) _then;

/// Create a copy of ContentRecordDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? type = null,Object? key = null,Object? data = null,}) {
  return _then(_ContentRecordDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,data: null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}

// dart format on
