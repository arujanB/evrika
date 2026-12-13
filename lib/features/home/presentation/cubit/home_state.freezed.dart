// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'home_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HomeState {

 List<PromoBanner> get banners; List<Product> get popular; bool get isLoading;/// Ошибка, когда показать нечего. При данных из кэша — `null`.
 Failure? get failure;/// Последний запрос не дошёл до сервера: на экране кэш.
 bool get isOffline;/// Когда баннеры и «Популярное» пришли с сервера. Блоки грузятся
/// отдельно, поэтому время у каждого своё.
 DateTime? get bannersUpdatedAt; DateTime? get popularUpdatedAt;
/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeStateCopyWith<HomeState> get copyWith => _$HomeStateCopyWithImpl<HomeState>(this as HomeState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as HomeState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeState&&const DeepCollectionEquality().equals(other.banners, _this.banners)&&const DeepCollectionEquality().equals(other.popular, _this.popular)&&(identical(other.isLoading, _this.isLoading) || other.isLoading == _this.isLoading)&&(identical(other.failure, _this.failure) || other.failure == _this.failure)&&(identical(other.isOffline, _this.isOffline) || other.isOffline == _this.isOffline)&&(identical(other.bannersUpdatedAt, _this.bannersUpdatedAt) || other.bannersUpdatedAt == _this.bannersUpdatedAt)&&(identical(other.popularUpdatedAt, _this.popularUpdatedAt) || other.popularUpdatedAt == _this.popularUpdatedAt));
}


@override
int get hashCode {
  final _this = this as HomeState;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.banners),const DeepCollectionEquality().hash(_this.popular),_this.isLoading,_this.failure,_this.isOffline,_this.bannersUpdatedAt,_this.popularUpdatedAt);
}

@override
String toString() {
  final _this = this as HomeState;
  return 'HomeState(banners: ${_this.banners}, popular: ${_this.popular}, isLoading: ${_this.isLoading}, failure: ${_this.failure}, isOffline: ${_this.isOffline}, bannersUpdatedAt: ${_this.bannersUpdatedAt}, popularUpdatedAt: ${_this.popularUpdatedAt})';
}


}

/// @nodoc
abstract mixin class $HomeStateCopyWith<$Res>  {
  factory $HomeStateCopyWith(HomeState value, $Res Function(HomeState) _then) = _$HomeStateCopyWithImpl;
@useResult
$Res call({
 List<PromoBanner> banners, List<Product> popular, bool isLoading, Failure? failure, bool isOffline, DateTime? bannersUpdatedAt, DateTime? popularUpdatedAt
});




}
/// @nodoc
class _$HomeStateCopyWithImpl<$Res>
    implements $HomeStateCopyWith<$Res> {
  _$HomeStateCopyWithImpl(this._self, this._then);

  final HomeState _self;
  final $Res Function(HomeState) _then;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? banners = null,Object? popular = null,Object? isLoading = null,Object? failure = freezed,Object? isOffline = null,Object? bannersUpdatedAt = freezed,Object? popularUpdatedAt = freezed,}) {
  return _then(HomeState(
banners: null == banners ? _self.banners : banners // ignore: cast_nullable_to_non_nullable
as List<PromoBanner>,popular: null == popular ? _self.popular : popular // ignore: cast_nullable_to_non_nullable
as List<Product>,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,isOffline: null == isOffline ? _self.isOffline : isOffline // ignore: cast_nullable_to_non_nullable
as bool,bannersUpdatedAt: freezed == bannersUpdatedAt ? _self.bannersUpdatedAt : bannersUpdatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,popularUpdatedAt: freezed == popularUpdatedAt ? _self.popularUpdatedAt : popularUpdatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [HomeState].
extension HomeStatePatterns on HomeState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HomeState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HomeState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HomeState value)  $default,){
final _that = this;
switch (_that) {
case _HomeState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HomeState value)?  $default,){
final _that = this;
switch (_that) {
case _HomeState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<PromoBanner> banners,  List<Product> popular,  bool isLoading,  Failure? failure,  bool isOffline,  DateTime? bannersUpdatedAt,  DateTime? popularUpdatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HomeState() when $default != null:
return $default(_that.banners,_that.popular,_that.isLoading,_that.failure,_that.isOffline,_that.bannersUpdatedAt,_that.popularUpdatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<PromoBanner> banners,  List<Product> popular,  bool isLoading,  Failure? failure,  bool isOffline,  DateTime? bannersUpdatedAt,  DateTime? popularUpdatedAt)  $default,) {final _that = this;
switch (_that) {
case _HomeState():
return $default(_that.banners,_that.popular,_that.isLoading,_that.failure,_that.isOffline,_that.bannersUpdatedAt,_that.popularUpdatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<PromoBanner> banners,  List<Product> popular,  bool isLoading,  Failure? failure,  bool isOffline,  DateTime? bannersUpdatedAt,  DateTime? popularUpdatedAt)?  $default,) {final _that = this;
switch (_that) {
case _HomeState() when $default != null:
return $default(_that.banners,_that.popular,_that.isLoading,_that.failure,_that.isOffline,_that.bannersUpdatedAt,_that.popularUpdatedAt);case _:
  return null;

}
}

}

/// @nodoc


class _HomeState extends HomeState {
  const _HomeState({ List<PromoBanner> banners = const <PromoBanner>[],  List<Product> popular = const <Product>[], this.isLoading = false, this.failure, this.isOffline = false, this.bannersUpdatedAt, this.popularUpdatedAt}): _banners = banners,_popular = popular,super._();
  

 final  List<PromoBanner> _banners;
@override@JsonKey() List<PromoBanner> get banners {
  if (_banners is EqualUnmodifiableListView) return _banners;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_banners);
}

 final  List<Product> _popular;
@override@JsonKey() List<Product> get popular {
  if (_popular is EqualUnmodifiableListView) return _popular;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_popular);
}

@override@JsonKey() final  bool isLoading;
/// Ошибка, когда показать нечего. При данных из кэша — `null`.
@override final  Failure? failure;
/// Последний запрос не дошёл до сервера: на экране кэш.
@override@JsonKey() final  bool isOffline;
/// Когда баннеры и «Популярное» пришли с сервера. Блоки грузятся
/// отдельно, поэтому время у каждого своё.
@override final  DateTime? bannersUpdatedAt;
@override final  DateTime? popularUpdatedAt;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HomeStateCopyWith<_HomeState> get copyWith => __$HomeStateCopyWithImpl<_HomeState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomeState&&const DeepCollectionEquality().equals(other.banners, _banners)&&const DeepCollectionEquality().equals(other.popular, _popular)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.isOffline, isOffline) || other.isOffline == isOffline)&&(identical(other.bannersUpdatedAt, bannersUpdatedAt) || other.bannersUpdatedAt == bannersUpdatedAt)&&(identical(other.popularUpdatedAt, popularUpdatedAt) || other.popularUpdatedAt == popularUpdatedAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_banners),const DeepCollectionEquality().hash(_popular),isLoading,failure,isOffline,bannersUpdatedAt,popularUpdatedAt);
}

@override
String toString() {
    return 'HomeState(banners: $banners, popular: $popular, isLoading: $isLoading, failure: $failure, isOffline: $isOffline, bannersUpdatedAt: $bannersUpdatedAt, popularUpdatedAt: $popularUpdatedAt)';
}


}

/// @nodoc
abstract mixin class _$HomeStateCopyWith<$Res> implements $HomeStateCopyWith<$Res> {
  factory _$HomeStateCopyWith(_HomeState value, $Res Function(_HomeState) _then) = __$HomeStateCopyWithImpl;
@override @useResult
$Res call({
 List<PromoBanner> banners, List<Product> popular, bool isLoading, Failure? failure, bool isOffline, DateTime? bannersUpdatedAt, DateTime? popularUpdatedAt
});




}
/// @nodoc
class __$HomeStateCopyWithImpl<$Res>
    implements _$HomeStateCopyWith<$Res> {
  __$HomeStateCopyWithImpl(this._self, this._then);

  final _HomeState _self;
  final $Res Function(_HomeState) _then;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? banners = null,Object? popular = null,Object? isLoading = null,Object? failure = freezed,Object? isOffline = null,Object? bannersUpdatedAt = freezed,Object? popularUpdatedAt = freezed,}) {
  return _then(_HomeState(
banners: null == banners ? _self._banners : banners // ignore: cast_nullable_to_non_nullable
as List<PromoBanner>,popular: null == popular ? _self._popular : popular // ignore: cast_nullable_to_non_nullable
as List<Product>,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,isOffline: null == isOffline ? _self.isOffline : isOffline // ignore: cast_nullable_to_non_nullable
as bool,bannersUpdatedAt: freezed == bannersUpdatedAt ? _self.bannersUpdatedAt : bannersUpdatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,popularUpdatedAt: freezed == popularUpdatedAt ? _self.popularUpdatedAt : popularUpdatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
