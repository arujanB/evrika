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

 String get id; String get type; String get key;/// ISO-8601. Нужен для сортировки уведомлений; у справочников может не быть.
 String? get createdAt; Map<String, dynamic> get data;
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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ContentRecordDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.key, _this.key) || other.key == _this.key)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&const DeepCollectionEquality().equals(other.data, _this.data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ContentRecordDto;
  return Object.hash(runtimeType,_this.id,_this.type,_this.key,_this.createdAt,const DeepCollectionEquality().hash(_this.data));
}

@override
String toString() {
  final _this = this as ContentRecordDto;
  return 'ContentRecordDto(id: ${_this.id}, type: ${_this.type}, key: ${_this.key}, createdAt: ${_this.createdAt}, data: ${_this.data})';
}


}

/// @nodoc
abstract mixin class $ContentRecordDtoCopyWith<$Res>  {
  factory $ContentRecordDtoCopyWith(ContentRecordDto value, $Res Function(ContentRecordDto) _then) = _$ContentRecordDtoCopyWithImpl;
@useResult
$Res call({
 String id, String type, String key, String? createdAt, Map<String, dynamic> data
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
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? type = null,Object? key = null,Object? createdAt = freezed,Object? data = null,}) {
  return _then(ContentRecordDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String type,  String key,  String? createdAt,  Map<String, dynamic> data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ContentRecordDto() when $default != null:
return $default(_that.id,_that.type,_that.key,_that.createdAt,_that.data);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String type,  String key,  String? createdAt,  Map<String, dynamic> data)  $default,) {final _that = this;
switch (_that) {
case _ContentRecordDto():
return $default(_that.id,_that.type,_that.key,_that.createdAt,_that.data);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String type,  String key,  String? createdAt,  Map<String, dynamic> data)?  $default,) {final _that = this;
switch (_that) {
case _ContentRecordDto() when $default != null:
return $default(_that.id,_that.type,_that.key,_that.createdAt,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ContentRecordDto implements ContentRecordDto {
  const _ContentRecordDto({this.id = '', required this.type, this.key = '', this.createdAt,  Map<String, dynamic> data = const <String, dynamic>{}}): _data = data;
  factory _ContentRecordDto.fromJson(Map<String, dynamic> json) => _$ContentRecordDtoFromJson(json);

@override@JsonKey() final  String id;
@override final  String type;
@override@JsonKey() final  String key;
/// ISO-8601. Нужен для сортировки уведомлений; у справочников может не быть.
@override final  String? createdAt;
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
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ContentRecordDto&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.key, key) || other.key == key)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&const DeepCollectionEquality().equals(other.data, _data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,type,key,createdAt,const DeepCollectionEquality().hash(_data));
}

@override
String toString() {
    return 'ContentRecordDto(id: $id, type: $type, key: $key, createdAt: $createdAt, data: $data)';
}


}

/// @nodoc
abstract mixin class _$ContentRecordDtoCopyWith<$Res> implements $ContentRecordDtoCopyWith<$Res> {
  factory _$ContentRecordDtoCopyWith(_ContentRecordDto value, $Res Function(_ContentRecordDto) _then) = __$ContentRecordDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String type, String key, String? createdAt, Map<String, dynamic> data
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
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? type = null,Object? key = null,Object? createdAt = freezed,Object? data = null,}) {
  return _then(_ContentRecordDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,data: null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}


/// @nodoc
mixin _$ContentRecordRequestDto {

 String get type; String get key; String get createdAt; Map<String, dynamic> get data;
/// Create a copy of ContentRecordRequestDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ContentRecordRequestDtoCopyWith<ContentRecordRequestDto> get copyWith => _$ContentRecordRequestDtoCopyWithImpl<ContentRecordRequestDto>(this as ContentRecordRequestDto, _$identity);

  /// Serializes this ContentRecordRequestDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ContentRecordRequestDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ContentRecordRequestDto&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.key, _this.key) || other.key == _this.key)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&const DeepCollectionEquality().equals(other.data, _this.data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ContentRecordRequestDto;
  return Object.hash(runtimeType,_this.type,_this.key,_this.createdAt,const DeepCollectionEquality().hash(_this.data));
}

@override
String toString() {
  final _this = this as ContentRecordRequestDto;
  return 'ContentRecordRequestDto(type: ${_this.type}, key: ${_this.key}, createdAt: ${_this.createdAt}, data: ${_this.data})';
}


}

/// @nodoc
abstract mixin class $ContentRecordRequestDtoCopyWith<$Res>  {
  factory $ContentRecordRequestDtoCopyWith(ContentRecordRequestDto value, $Res Function(ContentRecordRequestDto) _then) = _$ContentRecordRequestDtoCopyWithImpl;
@useResult
$Res call({
 String type, String key, String createdAt, Map<String, dynamic> data
});




}
/// @nodoc
class _$ContentRecordRequestDtoCopyWithImpl<$Res>
    implements $ContentRecordRequestDtoCopyWith<$Res> {
  _$ContentRecordRequestDtoCopyWithImpl(this._self, this._then);

  final ContentRecordRequestDto _self;
  final $Res Function(ContentRecordRequestDto) _then;

/// Create a copy of ContentRecordRequestDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? key = null,Object? createdAt = null,Object? data = null,}) {
  return _then(ContentRecordRequestDto(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [ContentRecordRequestDto].
extension ContentRecordRequestDtoPatterns on ContentRecordRequestDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ContentRecordRequestDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ContentRecordRequestDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ContentRecordRequestDto value)  $default,){
final _that = this;
switch (_that) {
case _ContentRecordRequestDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ContentRecordRequestDto value)?  $default,){
final _that = this;
switch (_that) {
case _ContentRecordRequestDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String type,  String key,  String createdAt,  Map<String, dynamic> data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ContentRecordRequestDto() when $default != null:
return $default(_that.type,_that.key,_that.createdAt,_that.data);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String type,  String key,  String createdAt,  Map<String, dynamic> data)  $default,) {final _that = this;
switch (_that) {
case _ContentRecordRequestDto():
return $default(_that.type,_that.key,_that.createdAt,_that.data);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String type,  String key,  String createdAt,  Map<String, dynamic> data)?  $default,) {final _that = this;
switch (_that) {
case _ContentRecordRequestDto() when $default != null:
return $default(_that.type,_that.key,_that.createdAt,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ContentRecordRequestDto implements ContentRecordRequestDto {
  const _ContentRecordRequestDto({required this.type, required this.key, required this.createdAt, required  Map<String, dynamic> data}): _data = data;
  factory _ContentRecordRequestDto.fromJson(Map<String, dynamic> json) => _$ContentRecordRequestDtoFromJson(json);

@override final  String type;
@override final  String key;
@override final  String createdAt;
 final  Map<String, dynamic> _data;
@override Map<String, dynamic> get data {
  if (_data is EqualUnmodifiableMapView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_data);
}


/// Create a copy of ContentRecordRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ContentRecordRequestDtoCopyWith<_ContentRecordRequestDto> get copyWith => __$ContentRecordRequestDtoCopyWithImpl<_ContentRecordRequestDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ContentRecordRequestDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ContentRecordRequestDto&&(identical(other.type, type) || other.type == type)&&(identical(other.key, key) || other.key == key)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&const DeepCollectionEquality().equals(other.data, _data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,type,key,createdAt,const DeepCollectionEquality().hash(_data));
}

@override
String toString() {
    return 'ContentRecordRequestDto(type: $type, key: $key, createdAt: $createdAt, data: $data)';
}


}

/// @nodoc
abstract mixin class _$ContentRecordRequestDtoCopyWith<$Res> implements $ContentRecordRequestDtoCopyWith<$Res> {
  factory _$ContentRecordRequestDtoCopyWith(_ContentRecordRequestDto value, $Res Function(_ContentRecordRequestDto) _then) = __$ContentRecordRequestDtoCopyWithImpl;
@override @useResult
$Res call({
 String type, String key, String createdAt, Map<String, dynamic> data
});




}
/// @nodoc
class __$ContentRecordRequestDtoCopyWithImpl<$Res>
    implements _$ContentRecordRequestDtoCopyWith<$Res> {
  __$ContentRecordRequestDtoCopyWithImpl(this._self, this._then);

  final _ContentRecordRequestDto _self;
  final $Res Function(_ContentRecordRequestDto) _then;

/// Create a copy of ContentRecordRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? key = null,Object? createdAt = null,Object? data = null,}) {
  return _then(_ContentRecordRequestDto(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,data: null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}


/// @nodoc
mixin _$ContentDataUpdateDto {

 Map<String, dynamic> get data;
/// Create a copy of ContentDataUpdateDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ContentDataUpdateDtoCopyWith<ContentDataUpdateDto> get copyWith => _$ContentDataUpdateDtoCopyWithImpl<ContentDataUpdateDto>(this as ContentDataUpdateDto, _$identity);

  /// Serializes this ContentDataUpdateDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ContentDataUpdateDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ContentDataUpdateDto&&const DeepCollectionEquality().equals(other.data, _this.data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ContentDataUpdateDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.data));
}

@override
String toString() {
  final _this = this as ContentDataUpdateDto;
  return 'ContentDataUpdateDto(data: ${_this.data})';
}


}

/// @nodoc
abstract mixin class $ContentDataUpdateDtoCopyWith<$Res>  {
  factory $ContentDataUpdateDtoCopyWith(ContentDataUpdateDto value, $Res Function(ContentDataUpdateDto) _then) = _$ContentDataUpdateDtoCopyWithImpl;
@useResult
$Res call({
 Map<String, dynamic> data
});




}
/// @nodoc
class _$ContentDataUpdateDtoCopyWithImpl<$Res>
    implements $ContentDataUpdateDtoCopyWith<$Res> {
  _$ContentDataUpdateDtoCopyWithImpl(this._self, this._then);

  final ContentDataUpdateDto _self;
  final $Res Function(ContentDataUpdateDto) _then;

/// Create a copy of ContentDataUpdateDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? data = null,}) {
  return _then(ContentDataUpdateDto(
data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [ContentDataUpdateDto].
extension ContentDataUpdateDtoPatterns on ContentDataUpdateDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ContentDataUpdateDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ContentDataUpdateDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ContentDataUpdateDto value)  $default,){
final _that = this;
switch (_that) {
case _ContentDataUpdateDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ContentDataUpdateDto value)?  $default,){
final _that = this;
switch (_that) {
case _ContentDataUpdateDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Map<String, dynamic> data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ContentDataUpdateDto() when $default != null:
return $default(_that.data);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Map<String, dynamic> data)  $default,) {final _that = this;
switch (_that) {
case _ContentDataUpdateDto():
return $default(_that.data);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Map<String, dynamic> data)?  $default,) {final _that = this;
switch (_that) {
case _ContentDataUpdateDto() when $default != null:
return $default(_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ContentDataUpdateDto implements ContentDataUpdateDto {
  const _ContentDataUpdateDto({required  Map<String, dynamic> data}): _data = data;
  factory _ContentDataUpdateDto.fromJson(Map<String, dynamic> json) => _$ContentDataUpdateDtoFromJson(json);

 final  Map<String, dynamic> _data;
@override Map<String, dynamic> get data {
  if (_data is EqualUnmodifiableMapView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_data);
}


/// Create a copy of ContentDataUpdateDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ContentDataUpdateDtoCopyWith<_ContentDataUpdateDto> get copyWith => __$ContentDataUpdateDtoCopyWithImpl<_ContentDataUpdateDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ContentDataUpdateDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ContentDataUpdateDto&&const DeepCollectionEquality().equals(other.data, _data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_data));
}

@override
String toString() {
    return 'ContentDataUpdateDto(data: $data)';
}


}

/// @nodoc
abstract mixin class _$ContentDataUpdateDtoCopyWith<$Res> implements $ContentDataUpdateDtoCopyWith<$Res> {
  factory _$ContentDataUpdateDtoCopyWith(_ContentDataUpdateDto value, $Res Function(_ContentDataUpdateDto) _then) = __$ContentDataUpdateDtoCopyWithImpl;
@override @useResult
$Res call({
 Map<String, dynamic> data
});




}
/// @nodoc
class __$ContentDataUpdateDtoCopyWithImpl<$Res>
    implements _$ContentDataUpdateDtoCopyWith<$Res> {
  __$ContentDataUpdateDtoCopyWithImpl(this._self, this._then);

  final _ContentDataUpdateDto _self;
  final $Res Function(_ContentDataUpdateDto) _then;

/// Create a copy of ContentDataUpdateDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? data = null,}) {
  return _then(_ContentDataUpdateDto(
data: null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}

// dart format on
