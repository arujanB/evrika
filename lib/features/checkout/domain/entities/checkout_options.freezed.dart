// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'checkout_options.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CheckoutOptions {

 CheckoutConfig get config; List<Store> get stores;
/// Create a copy of CheckoutOptions
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CheckoutOptionsCopyWith<CheckoutOptions> get copyWith => _$CheckoutOptionsCopyWithImpl<CheckoutOptions>(this as CheckoutOptions, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CheckoutOptions;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CheckoutOptions&&(identical(other.config, _this.config) || other.config == _this.config)&&const DeepCollectionEquality().equals(other.stores, _this.stores));
}


@override
int get hashCode {
  final _this = this as CheckoutOptions;
  return Object.hash(runtimeType,_this.config,const DeepCollectionEquality().hash(_this.stores));
}

@override
String toString() {
  final _this = this as CheckoutOptions;
  return 'CheckoutOptions(config: ${_this.config}, stores: ${_this.stores})';
}


}

/// @nodoc
abstract mixin class $CheckoutOptionsCopyWith<$Res>  {
  factory $CheckoutOptionsCopyWith(CheckoutOptions value, $Res Function(CheckoutOptions) _then) = _$CheckoutOptionsCopyWithImpl;
@useResult
$Res call({
 CheckoutConfig config, List<Store> stores
});


$CheckoutConfigCopyWith<$Res> get config;

}
/// @nodoc
class _$CheckoutOptionsCopyWithImpl<$Res>
    implements $CheckoutOptionsCopyWith<$Res> {
  _$CheckoutOptionsCopyWithImpl(this._self, this._then);

  final CheckoutOptions _self;
  final $Res Function(CheckoutOptions) _then;

/// Create a copy of CheckoutOptions
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? config = null,Object? stores = null,}) {
  return _then(CheckoutOptions(
config: null == config ? _self.config : config // ignore: cast_nullable_to_non_nullable
as CheckoutConfig,stores: null == stores ? _self.stores : stores // ignore: cast_nullable_to_non_nullable
as List<Store>,
  ));
}
/// Create a copy of CheckoutOptions
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CheckoutConfigCopyWith<$Res> get config {
  
  return $CheckoutConfigCopyWith<$Res>(_self.config, (value) {
    return _then(_self.copyWith(config: value));
  });
}
}


/// Adds pattern-matching-related methods to [CheckoutOptions].
extension CheckoutOptionsPatterns on CheckoutOptions {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CheckoutOptions value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CheckoutOptions() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CheckoutOptions value)  $default,){
final _that = this;
switch (_that) {
case _CheckoutOptions():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CheckoutOptions value)?  $default,){
final _that = this;
switch (_that) {
case _CheckoutOptions() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CheckoutConfig config,  List<Store> stores)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CheckoutOptions() when $default != null:
return $default(_that.config,_that.stores);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CheckoutConfig config,  List<Store> stores)  $default,) {final _that = this;
switch (_that) {
case _CheckoutOptions():
return $default(_that.config,_that.stores);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CheckoutConfig config,  List<Store> stores)?  $default,) {final _that = this;
switch (_that) {
case _CheckoutOptions() when $default != null:
return $default(_that.config,_that.stores);case _:
  return null;

}
}

}

/// @nodoc


class _CheckoutOptions implements CheckoutOptions {
  const _CheckoutOptions({required this.config, required  List<Store> stores}): _stores = stores;
  

@override final  CheckoutConfig config;
 final  List<Store> _stores;
@override List<Store> get stores {
  if (_stores is EqualUnmodifiableListView) return _stores;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_stores);
}


/// Create a copy of CheckoutOptions
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CheckoutOptionsCopyWith<_CheckoutOptions> get copyWith => __$CheckoutOptionsCopyWithImpl<_CheckoutOptions>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CheckoutOptions&&(identical(other.config, config) || other.config == config)&&const DeepCollectionEquality().equals(other.stores, _stores));
}


@override
int get hashCode {
    return Object.hash(runtimeType,config,const DeepCollectionEquality().hash(_stores));
}

@override
String toString() {
    return 'CheckoutOptions(config: $config, stores: $stores)';
}


}

/// @nodoc
abstract mixin class _$CheckoutOptionsCopyWith<$Res> implements $CheckoutOptionsCopyWith<$Res> {
  factory _$CheckoutOptionsCopyWith(_CheckoutOptions value, $Res Function(_CheckoutOptions) _then) = __$CheckoutOptionsCopyWithImpl;
@override @useResult
$Res call({
 CheckoutConfig config, List<Store> stores
});


@override $CheckoutConfigCopyWith<$Res> get config;

}
/// @nodoc
class __$CheckoutOptionsCopyWithImpl<$Res>
    implements _$CheckoutOptionsCopyWith<$Res> {
  __$CheckoutOptionsCopyWithImpl(this._self, this._then);

  final _CheckoutOptions _self;
  final $Res Function(_CheckoutOptions) _then;

/// Create a copy of CheckoutOptions
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? config = null,Object? stores = null,}) {
  return _then(_CheckoutOptions(
config: null == config ? _self.config : config // ignore: cast_nullable_to_non_nullable
as CheckoutConfig,stores: null == stores ? _self._stores : stores // ignore: cast_nullable_to_non_nullable
as List<Store>,
  ));
}

/// Create a copy of CheckoutOptions
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CheckoutConfigCopyWith<$Res> get config {
  
  return $CheckoutConfigCopyWith<$Res>(_self.config, (value) {
    return _then(_self.copyWith(config: value));
  });
}
}

// dart format on
