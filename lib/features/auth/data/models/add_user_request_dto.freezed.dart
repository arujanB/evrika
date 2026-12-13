// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'add_user_request_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AddUserRequestDto {

 String get firstName; String get lastName; String get password; String? get email; String? get phone;
/// Create a copy of AddUserRequestDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddUserRequestDtoCopyWith<AddUserRequestDto> get copyWith => _$AddUserRequestDtoCopyWithImpl<AddUserRequestDto>(this as AddUserRequestDto, _$identity);

  /// Serializes this AddUserRequestDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AddUserRequestDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddUserRequestDto&&(identical(other.firstName, _this.firstName) || other.firstName == _this.firstName)&&(identical(other.lastName, _this.lastName) || other.lastName == _this.lastName)&&(identical(other.password, _this.password) || other.password == _this.password)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.phone, _this.phone) || other.phone == _this.phone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AddUserRequestDto;
  return Object.hash(runtimeType,_this.firstName,_this.lastName,_this.password,_this.email,_this.phone);
}

@override
String toString() {
  final _this = this as AddUserRequestDto;
  return 'AddUserRequestDto(firstName: ${_this.firstName}, lastName: ${_this.lastName}, password: ${_this.password}, email: ${_this.email}, phone: ${_this.phone})';
}


}

/// @nodoc
abstract mixin class $AddUserRequestDtoCopyWith<$Res>  {
  factory $AddUserRequestDtoCopyWith(AddUserRequestDto value, $Res Function(AddUserRequestDto) _then) = _$AddUserRequestDtoCopyWithImpl;
@useResult
$Res call({
 String firstName, String lastName, String password, String? email, String? phone
});




}
/// @nodoc
class _$AddUserRequestDtoCopyWithImpl<$Res>
    implements $AddUserRequestDtoCopyWith<$Res> {
  _$AddUserRequestDtoCopyWithImpl(this._self, this._then);

  final AddUserRequestDto _self;
  final $Res Function(AddUserRequestDto) _then;

/// Create a copy of AddUserRequestDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? firstName = null,Object? lastName = null,Object? password = null,Object? email = freezed,Object? phone = freezed,}) {
  return _then(AddUserRequestDto(
firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,lastName: null == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AddUserRequestDto].
extension AddUserRequestDtoPatterns on AddUserRequestDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AddUserRequestDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AddUserRequestDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AddUserRequestDto value)  $default,){
final _that = this;
switch (_that) {
case _AddUserRequestDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AddUserRequestDto value)?  $default,){
final _that = this;
switch (_that) {
case _AddUserRequestDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String firstName,  String lastName,  String password,  String? email,  String? phone)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AddUserRequestDto() when $default != null:
return $default(_that.firstName,_that.lastName,_that.password,_that.email,_that.phone);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String firstName,  String lastName,  String password,  String? email,  String? phone)  $default,) {final _that = this;
switch (_that) {
case _AddUserRequestDto():
return $default(_that.firstName,_that.lastName,_that.password,_that.email,_that.phone);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String firstName,  String lastName,  String password,  String? email,  String? phone)?  $default,) {final _that = this;
switch (_that) {
case _AddUserRequestDto() when $default != null:
return $default(_that.firstName,_that.lastName,_that.password,_that.email,_that.phone);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(includeIfNull: false)
class _AddUserRequestDto implements AddUserRequestDto {
  const _AddUserRequestDto({required this.firstName, required this.lastName, required this.password, this.email, this.phone});
  factory _AddUserRequestDto.fromJson(Map<String, dynamic> json) => _$AddUserRequestDtoFromJson(json);

@override final  String firstName;
@override final  String lastName;
@override final  String password;
@override final  String? email;
@override final  String? phone;

/// Create a copy of AddUserRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddUserRequestDtoCopyWith<_AddUserRequestDto> get copyWith => __$AddUserRequestDtoCopyWithImpl<_AddUserRequestDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AddUserRequestDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddUserRequestDto&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.password, password) || other.password == password)&&(identical(other.email, email) || other.email == email)&&(identical(other.phone, phone) || other.phone == phone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,firstName,lastName,password,email,phone);
}

@override
String toString() {
    return 'AddUserRequestDto(firstName: $firstName, lastName: $lastName, password: $password, email: $email, phone: $phone)';
}


}

/// @nodoc
abstract mixin class _$AddUserRequestDtoCopyWith<$Res> implements $AddUserRequestDtoCopyWith<$Res> {
  factory _$AddUserRequestDtoCopyWith(_AddUserRequestDto value, $Res Function(_AddUserRequestDto) _then) = __$AddUserRequestDtoCopyWithImpl;
@override @useResult
$Res call({
 String firstName, String lastName, String password, String? email, String? phone
});




}
/// @nodoc
class __$AddUserRequestDtoCopyWithImpl<$Res>
    implements _$AddUserRequestDtoCopyWith<$Res> {
  __$AddUserRequestDtoCopyWithImpl(this._self, this._then);

  final _AddUserRequestDto _self;
  final $Res Function(_AddUserRequestDto) _then;

/// Create a copy of AddUserRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? firstName = null,Object? lastName = null,Object? password = null,Object? email = freezed,Object? phone = freezed,}) {
  return _then(_AddUserRequestDto(
firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,lastName: null == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
