// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'login_identifier.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LoginIdentifier {

 String get value;
/// Create a copy of LoginIdentifier
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoginIdentifierCopyWith<LoginIdentifier> get copyWith => _$LoginIdentifierCopyWithImpl<LoginIdentifier>(this as LoginIdentifier, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LoginIdentifier;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginIdentifier&&(identical(other.value, _this.value) || other.value == _this.value));
}


@override
int get hashCode {
  final _this = this as LoginIdentifier;
  return Object.hash(runtimeType,_this.value);
}

@override
String toString() {
  final _this = this as LoginIdentifier;
  return 'LoginIdentifier(value: ${_this.value})';
}


}

/// @nodoc
abstract mixin class $LoginIdentifierCopyWith<$Res>  {
  factory $LoginIdentifierCopyWith(LoginIdentifier value, $Res Function(LoginIdentifier) _then) = _$LoginIdentifierCopyWithImpl;
@useResult
$Res call({
 String value
});




}
/// @nodoc
class _$LoginIdentifierCopyWithImpl<$Res>
    implements $LoginIdentifierCopyWith<$Res> {
  _$LoginIdentifierCopyWithImpl(this._self, this._then);

  final LoginIdentifier _self;
  final $Res Function(LoginIdentifier) _then;

/// Create a copy of LoginIdentifier
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? value = null,}) {
  return _then(_self.copyWith(
value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [LoginIdentifier].
extension LoginIdentifierPatterns on LoginIdentifier {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( EmailIdentifier value)?  email,TResult Function( PhoneIdentifier value)?  phone,required TResult orElse(),}){
final _that = this;
switch (_that) {
case EmailIdentifier() when email != null:
return email(_that);case PhoneIdentifier() when phone != null:
return phone(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( EmailIdentifier value)  email,required TResult Function( PhoneIdentifier value)  phone,}){
final _that = this;
switch (_that) {
case EmailIdentifier():
return email(_that);case PhoneIdentifier():
return phone(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( EmailIdentifier value)?  email,TResult? Function( PhoneIdentifier value)?  phone,}){
final _that = this;
switch (_that) {
case EmailIdentifier() when email != null:
return email(_that);case PhoneIdentifier() when phone != null:
return phone(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String value)?  email,TResult Function( String value)?  phone,required TResult orElse(),}) {final _that = this;
switch (_that) {
case EmailIdentifier() when email != null:
return email(_that.value);case PhoneIdentifier() when phone != null:
return phone(_that.value);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String value)  email,required TResult Function( String value)  phone,}) {final _that = this;
switch (_that) {
case EmailIdentifier():
return email(_that.value);case PhoneIdentifier():
return phone(_that.value);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String value)?  email,TResult? Function( String value)?  phone,}) {final _that = this;
switch (_that) {
case EmailIdentifier() when email != null:
return email(_that.value);case PhoneIdentifier() when phone != null:
return phone(_that.value);case _:
  return null;

}
}

}

/// @nodoc


class EmailIdentifier implements LoginIdentifier {
  const EmailIdentifier(this.value);
  

@override final  String value;

/// Create a copy of LoginIdentifier
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EmailIdentifierCopyWith<EmailIdentifier> get copyWith => _$EmailIdentifierCopyWithImpl<EmailIdentifier>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is EmailIdentifier&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode {
    return Object.hash(runtimeType,value);
}

@override
String toString() {
    return 'LoginIdentifier.email(value: $value)';
}


}

/// @nodoc
abstract mixin class $EmailIdentifierCopyWith<$Res> implements $LoginIdentifierCopyWith<$Res> {
  factory $EmailIdentifierCopyWith(EmailIdentifier value, $Res Function(EmailIdentifier) _then) = _$EmailIdentifierCopyWithImpl;
@override @useResult
$Res call({
 String value
});




}
/// @nodoc
class _$EmailIdentifierCopyWithImpl<$Res>
    implements $EmailIdentifierCopyWith<$Res> {
  _$EmailIdentifierCopyWithImpl(this._self, this._then);

  final EmailIdentifier _self;
  final $Res Function(EmailIdentifier) _then;

/// Create a copy of LoginIdentifier
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? value = null,}) {
  return _then(EmailIdentifier(
null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class PhoneIdentifier implements LoginIdentifier {
  const PhoneIdentifier(this.value);
  

@override final  String value;

/// Create a copy of LoginIdentifier
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PhoneIdentifierCopyWith<PhoneIdentifier> get copyWith => _$PhoneIdentifierCopyWithImpl<PhoneIdentifier>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PhoneIdentifier&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode {
    return Object.hash(runtimeType,value);
}

@override
String toString() {
    return 'LoginIdentifier.phone(value: $value)';
}


}

/// @nodoc
abstract mixin class $PhoneIdentifierCopyWith<$Res> implements $LoginIdentifierCopyWith<$Res> {
  factory $PhoneIdentifierCopyWith(PhoneIdentifier value, $Res Function(PhoneIdentifier) _then) = _$PhoneIdentifierCopyWithImpl;
@override @useResult
$Res call({
 String value
});




}
/// @nodoc
class _$PhoneIdentifierCopyWithImpl<$Res>
    implements $PhoneIdentifierCopyWith<$Res> {
  _$PhoneIdentifierCopyWithImpl(this._self, this._then);

  final PhoneIdentifier _self;
  final $Res Function(PhoneIdentifier) _then;

/// Create a copy of LoginIdentifier
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? value = null,}) {
  return _then(PhoneIdentifier(
null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
