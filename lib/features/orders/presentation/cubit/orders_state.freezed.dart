// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'orders_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OrdersState {

/// Чьи заказы. `null` — ещё не знаем (не вошли).
 int? get userId; List<Order> get orders; bool get isLoading;/// Загрузили хотя бы раз (кэш или сеть): пустой список — «нет заказов».
 bool get isLoaded;/// Ошибка, когда показать нечего. При данных из кэша — `null`.
 Failure? get failure;/// Последний запрос не дошёл до сервера: на экране кэш.
 bool get isOffline;/// Когда показанные данные пришли с сервера.
 DateTime? get updatedAt;
/// Create a copy of OrdersState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrdersStateCopyWith<OrdersState> get copyWith => _$OrdersStateCopyWithImpl<OrdersState>(this as OrdersState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as OrdersState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrdersState&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&const DeepCollectionEquality().equals(other.orders, _this.orders)&&(identical(other.isLoading, _this.isLoading) || other.isLoading == _this.isLoading)&&(identical(other.isLoaded, _this.isLoaded) || other.isLoaded == _this.isLoaded)&&(identical(other.failure, _this.failure) || other.failure == _this.failure)&&(identical(other.isOffline, _this.isOffline) || other.isOffline == _this.isOffline)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}


@override
int get hashCode {
  final _this = this as OrdersState;
  return Object.hash(runtimeType,_this.userId,const DeepCollectionEquality().hash(_this.orders),_this.isLoading,_this.isLoaded,_this.failure,_this.isOffline,_this.updatedAt);
}

@override
String toString() {
  final _this = this as OrdersState;
  return 'OrdersState(userId: ${_this.userId}, orders: ${_this.orders}, isLoading: ${_this.isLoading}, isLoaded: ${_this.isLoaded}, failure: ${_this.failure}, isOffline: ${_this.isOffline}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $OrdersStateCopyWith<$Res>  {
  factory $OrdersStateCopyWith(OrdersState value, $Res Function(OrdersState) _then) = _$OrdersStateCopyWithImpl;
@useResult
$Res call({
 int? userId, List<Order> orders, bool isLoading, bool isLoaded, Failure? failure, bool isOffline, DateTime? updatedAt
});




}
/// @nodoc
class _$OrdersStateCopyWithImpl<$Res>
    implements $OrdersStateCopyWith<$Res> {
  _$OrdersStateCopyWithImpl(this._self, this._then);

  final OrdersState _self;
  final $Res Function(OrdersState) _then;

/// Create a copy of OrdersState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? userId = freezed,Object? orders = null,Object? isLoading = null,Object? isLoaded = null,Object? failure = freezed,Object? isOffline = null,Object? updatedAt = freezed,}) {
  return _then(OrdersState(
userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int?,orders: null == orders ? _self.orders : orders // ignore: cast_nullable_to_non_nullable
as List<Order>,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isLoaded: null == isLoaded ? _self.isLoaded : isLoaded // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,isOffline: null == isOffline ? _self.isOffline : isOffline // ignore: cast_nullable_to_non_nullable
as bool,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [OrdersState].
extension OrdersStatePatterns on OrdersState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrdersState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrdersState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrdersState value)  $default,){
final _that = this;
switch (_that) {
case _OrdersState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrdersState value)?  $default,){
final _that = this;
switch (_that) {
case _OrdersState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? userId,  List<Order> orders,  bool isLoading,  bool isLoaded,  Failure? failure,  bool isOffline,  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrdersState() when $default != null:
return $default(_that.userId,_that.orders,_that.isLoading,_that.isLoaded,_that.failure,_that.isOffline,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? userId,  List<Order> orders,  bool isLoading,  bool isLoaded,  Failure? failure,  bool isOffline,  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _OrdersState():
return $default(_that.userId,_that.orders,_that.isLoading,_that.isLoaded,_that.failure,_that.isOffline,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? userId,  List<Order> orders,  bool isLoading,  bool isLoaded,  Failure? failure,  bool isOffline,  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _OrdersState() when $default != null:
return $default(_that.userId,_that.orders,_that.isLoading,_that.isLoaded,_that.failure,_that.isOffline,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc


class _OrdersState implements OrdersState {
  const _OrdersState({this.userId,  List<Order> orders = const <Order>[], this.isLoading = false, this.isLoaded = false, this.failure, this.isOffline = false, this.updatedAt}): _orders = orders;
  

/// Чьи заказы. `null` — ещё не знаем (не вошли).
@override final  int? userId;
 final  List<Order> _orders;
@override@JsonKey() List<Order> get orders {
  if (_orders is EqualUnmodifiableListView) return _orders;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_orders);
}

@override@JsonKey() final  bool isLoading;
/// Загрузили хотя бы раз (кэш или сеть): пустой список — «нет заказов».
@override@JsonKey() final  bool isLoaded;
/// Ошибка, когда показать нечего. При данных из кэша — `null`.
@override final  Failure? failure;
/// Последний запрос не дошёл до сервера: на экране кэш.
@override@JsonKey() final  bool isOffline;
/// Когда показанные данные пришли с сервера.
@override final  DateTime? updatedAt;

/// Create a copy of OrdersState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrdersStateCopyWith<_OrdersState> get copyWith => __$OrdersStateCopyWithImpl<_OrdersState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrdersState&&(identical(other.userId, userId) || other.userId == userId)&&const DeepCollectionEquality().equals(other.orders, _orders)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isLoaded, isLoaded) || other.isLoaded == isLoaded)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.isOffline, isOffline) || other.isOffline == isOffline)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,userId,const DeepCollectionEquality().hash(_orders),isLoading,isLoaded,failure,isOffline,updatedAt);
}

@override
String toString() {
    return 'OrdersState(userId: $userId, orders: $orders, isLoading: $isLoading, isLoaded: $isLoaded, failure: $failure, isOffline: $isOffline, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$OrdersStateCopyWith<$Res> implements $OrdersStateCopyWith<$Res> {
  factory _$OrdersStateCopyWith(_OrdersState value, $Res Function(_OrdersState) _then) = __$OrdersStateCopyWithImpl;
@override @useResult
$Res call({
 int? userId, List<Order> orders, bool isLoading, bool isLoaded, Failure? failure, bool isOffline, DateTime? updatedAt
});




}
/// @nodoc
class __$OrdersStateCopyWithImpl<$Res>
    implements _$OrdersStateCopyWith<$Res> {
  __$OrdersStateCopyWithImpl(this._self, this._then);

  final _OrdersState _self;
  final $Res Function(_OrdersState) _then;

/// Create a copy of OrdersState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? userId = freezed,Object? orders = null,Object? isLoading = null,Object? isLoaded = null,Object? failure = freezed,Object? isOffline = null,Object? updatedAt = freezed,}) {
  return _then(_OrdersState(
userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int?,orders: null == orders ? _self._orders : orders // ignore: cast_nullable_to_non_nullable
as List<Order>,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isLoaded: null == isLoaded ? _self.isLoaded : isLoaded // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,isOffline: null == isOffline ? _self.isOffline : isOffline // ignore: cast_nullable_to_non_nullable
as bool,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
