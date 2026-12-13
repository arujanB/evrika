// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'users_filter_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UsersFilterResponseDto {

 List<UserDto> get users;
/// Create a copy of UsersFilterResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UsersFilterResponseDtoCopyWith<UsersFilterResponseDto> get copyWith => _$UsersFilterResponseDtoCopyWithImpl<UsersFilterResponseDto>(this as UsersFilterResponseDto, _$identity);

  /// Serializes this UsersFilterResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UsersFilterResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UsersFilterResponseDto&&const DeepCollectionEquality().equals(other.users, _this.users));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UsersFilterResponseDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.users));
}

@override
String toString() {
  final _this = this as UsersFilterResponseDto;
  return 'UsersFilterResponseDto(users: ${_this.users})';
}


}

/// @nodoc
abstract mixin class $UsersFilterResponseDtoCopyWith<$Res>  {
  factory $UsersFilterResponseDtoCopyWith(UsersFilterResponseDto value, $Res Function(UsersFilterResponseDto) _then) = _$UsersFilterResponseDtoCopyWithImpl;
@useResult
$Res call({
 List<UserDto> users
});




}
/// @nodoc
class _$UsersFilterResponseDtoCopyWithImpl<$Res>
    implements $UsersFilterResponseDtoCopyWith<$Res> {
  _$UsersFilterResponseDtoCopyWithImpl(this._self, this._then);

  final UsersFilterResponseDto _self;
  final $Res Function(UsersFilterResponseDto) _then;

/// Create a copy of UsersFilterResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? users = null,}) {
  return _then(UsersFilterResponseDto(
users: null == users ? _self.users : users // ignore: cast_nullable_to_non_nullable
as List<UserDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [UsersFilterResponseDto].
extension UsersFilterResponseDtoPatterns on UsersFilterResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UsersFilterResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UsersFilterResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UsersFilterResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _UsersFilterResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UsersFilterResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _UsersFilterResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<UserDto> users)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UsersFilterResponseDto() when $default != null:
return $default(_that.users);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<UserDto> users)  $default,) {final _that = this;
switch (_that) {
case _UsersFilterResponseDto():
return $default(_that.users);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<UserDto> users)?  $default,) {final _that = this;
switch (_that) {
case _UsersFilterResponseDto() when $default != null:
return $default(_that.users);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UsersFilterResponseDto implements UsersFilterResponseDto {
  const _UsersFilterResponseDto({ List<UserDto> users = const <UserDto>[]}): _users = users;
  factory _UsersFilterResponseDto.fromJson(Map<String, dynamic> json) => _$UsersFilterResponseDtoFromJson(json);

 final  List<UserDto> _users;
@override@JsonKey() List<UserDto> get users {
  if (_users is EqualUnmodifiableListView) return _users;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_users);
}


/// Create a copy of UsersFilterResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UsersFilterResponseDtoCopyWith<_UsersFilterResponseDto> get copyWith => __$UsersFilterResponseDtoCopyWithImpl<_UsersFilterResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UsersFilterResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UsersFilterResponseDto&&const DeepCollectionEquality().equals(other.users, _users));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_users));
}

@override
String toString() {
    return 'UsersFilterResponseDto(users: $users)';
}


}

/// @nodoc
abstract mixin class _$UsersFilterResponseDtoCopyWith<$Res> implements $UsersFilterResponseDtoCopyWith<$Res> {
  factory _$UsersFilterResponseDtoCopyWith(_UsersFilterResponseDto value, $Res Function(_UsersFilterResponseDto) _then) = __$UsersFilterResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 List<UserDto> users
});




}
/// @nodoc
class __$UsersFilterResponseDtoCopyWithImpl<$Res>
    implements _$UsersFilterResponseDtoCopyWith<$Res> {
  __$UsersFilterResponseDtoCopyWithImpl(this._self, this._then);

  final _UsersFilterResponseDto _self;
  final $Res Function(_UsersFilterResponseDto) _then;

/// Create a copy of UsersFilterResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? users = null,}) {
  return _then(_UsersFilterResponseDto(
users: null == users ? _self._users : users // ignore: cast_nullable_to_non_nullable
as List<UserDto>,
  ));
}


}

// dart format on
