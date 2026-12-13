// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'card_payment_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CardPaymentState {

/// Заказ (для суммы на кнопке). `null` — ещё загружаем.
 Order? get order; Failure? get loadFailure; CardFieldError? get numberError; CardFieldError? get expiryError; CardFieldError? get cvvError;/// Идёт оплата: кнопка неактивна, повторное нажатие игнорируется.
 bool get isPaying;/// Банк отказал — можно попробовать другую карту.
 bool get declined;/// Сеть или сервер подвели при оплате.
 Failure? get payFailure;/// Оплачено: экран очищает корзину и уходит на «Заказ оформлен».
 bool get paid;
/// Create a copy of CardPaymentState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CardPaymentStateCopyWith<CardPaymentState> get copyWith => _$CardPaymentStateCopyWithImpl<CardPaymentState>(this as CardPaymentState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CardPaymentState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CardPaymentState&&(identical(other.order, _this.order) || other.order == _this.order)&&(identical(other.loadFailure, _this.loadFailure) || other.loadFailure == _this.loadFailure)&&(identical(other.numberError, _this.numberError) || other.numberError == _this.numberError)&&(identical(other.expiryError, _this.expiryError) || other.expiryError == _this.expiryError)&&(identical(other.cvvError, _this.cvvError) || other.cvvError == _this.cvvError)&&(identical(other.isPaying, _this.isPaying) || other.isPaying == _this.isPaying)&&(identical(other.declined, _this.declined) || other.declined == _this.declined)&&(identical(other.payFailure, _this.payFailure) || other.payFailure == _this.payFailure)&&(identical(other.paid, _this.paid) || other.paid == _this.paid));
}


@override
int get hashCode {
  final _this = this as CardPaymentState;
  return Object.hash(runtimeType,_this.order,_this.loadFailure,_this.numberError,_this.expiryError,_this.cvvError,_this.isPaying,_this.declined,_this.payFailure,_this.paid);
}

@override
String toString() {
  final _this = this as CardPaymentState;
  return 'CardPaymentState(order: ${_this.order}, loadFailure: ${_this.loadFailure}, numberError: ${_this.numberError}, expiryError: ${_this.expiryError}, cvvError: ${_this.cvvError}, isPaying: ${_this.isPaying}, declined: ${_this.declined}, payFailure: ${_this.payFailure}, paid: ${_this.paid})';
}


}

/// @nodoc
abstract mixin class $CardPaymentStateCopyWith<$Res>  {
  factory $CardPaymentStateCopyWith(CardPaymentState value, $Res Function(CardPaymentState) _then) = _$CardPaymentStateCopyWithImpl;
@useResult
$Res call({
 Order? order, Failure? loadFailure, CardFieldError? numberError, CardFieldError? expiryError, CardFieldError? cvvError, bool isPaying, bool declined, Failure? payFailure, bool paid
});


$OrderCopyWith<$Res>? get order;

}
/// @nodoc
class _$CardPaymentStateCopyWithImpl<$Res>
    implements $CardPaymentStateCopyWith<$Res> {
  _$CardPaymentStateCopyWithImpl(this._self, this._then);

  final CardPaymentState _self;
  final $Res Function(CardPaymentState) _then;

/// Create a copy of CardPaymentState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? order = freezed,Object? loadFailure = freezed,Object? numberError = freezed,Object? expiryError = freezed,Object? cvvError = freezed,Object? isPaying = null,Object? declined = null,Object? payFailure = freezed,Object? paid = null,}) {
  return _then(CardPaymentState(
order: freezed == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as Order?,loadFailure: freezed == loadFailure ? _self.loadFailure : loadFailure // ignore: cast_nullable_to_non_nullable
as Failure?,numberError: freezed == numberError ? _self.numberError : numberError // ignore: cast_nullable_to_non_nullable
as CardFieldError?,expiryError: freezed == expiryError ? _self.expiryError : expiryError // ignore: cast_nullable_to_non_nullable
as CardFieldError?,cvvError: freezed == cvvError ? _self.cvvError : cvvError // ignore: cast_nullable_to_non_nullable
as CardFieldError?,isPaying: null == isPaying ? _self.isPaying : isPaying // ignore: cast_nullable_to_non_nullable
as bool,declined: null == declined ? _self.declined : declined // ignore: cast_nullable_to_non_nullable
as bool,payFailure: freezed == payFailure ? _self.payFailure : payFailure // ignore: cast_nullable_to_non_nullable
as Failure?,paid: null == paid ? _self.paid : paid // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of CardPaymentState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrderCopyWith<$Res>? get order {
    if (_self.order == null) {
    return null;
  }

  return $OrderCopyWith<$Res>(_self.order!, (value) {
    return _then(_self.copyWith(order: value));
  });
}
}


/// Adds pattern-matching-related methods to [CardPaymentState].
extension CardPaymentStatePatterns on CardPaymentState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CardPaymentState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CardPaymentState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CardPaymentState value)  $default,){
final _that = this;
switch (_that) {
case _CardPaymentState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CardPaymentState value)?  $default,){
final _that = this;
switch (_that) {
case _CardPaymentState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Order? order,  Failure? loadFailure,  CardFieldError? numberError,  CardFieldError? expiryError,  CardFieldError? cvvError,  bool isPaying,  bool declined,  Failure? payFailure,  bool paid)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CardPaymentState() when $default != null:
return $default(_that.order,_that.loadFailure,_that.numberError,_that.expiryError,_that.cvvError,_that.isPaying,_that.declined,_that.payFailure,_that.paid);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Order? order,  Failure? loadFailure,  CardFieldError? numberError,  CardFieldError? expiryError,  CardFieldError? cvvError,  bool isPaying,  bool declined,  Failure? payFailure,  bool paid)  $default,) {final _that = this;
switch (_that) {
case _CardPaymentState():
return $default(_that.order,_that.loadFailure,_that.numberError,_that.expiryError,_that.cvvError,_that.isPaying,_that.declined,_that.payFailure,_that.paid);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Order? order,  Failure? loadFailure,  CardFieldError? numberError,  CardFieldError? expiryError,  CardFieldError? cvvError,  bool isPaying,  bool declined,  Failure? payFailure,  bool paid)?  $default,) {final _that = this;
switch (_that) {
case _CardPaymentState() when $default != null:
return $default(_that.order,_that.loadFailure,_that.numberError,_that.expiryError,_that.cvvError,_that.isPaying,_that.declined,_that.payFailure,_that.paid);case _:
  return null;

}
}

}

/// @nodoc


class _CardPaymentState implements CardPaymentState {
  const _CardPaymentState({this.order, this.loadFailure, this.numberError, this.expiryError, this.cvvError, this.isPaying = false, this.declined = false, this.payFailure, this.paid = false});
  

/// Заказ (для суммы на кнопке). `null` — ещё загружаем.
@override final  Order? order;
@override final  Failure? loadFailure;
@override final  CardFieldError? numberError;
@override final  CardFieldError? expiryError;
@override final  CardFieldError? cvvError;
/// Идёт оплата: кнопка неактивна, повторное нажатие игнорируется.
@override@JsonKey() final  bool isPaying;
/// Банк отказал — можно попробовать другую карту.
@override@JsonKey() final  bool declined;
/// Сеть или сервер подвели при оплате.
@override final  Failure? payFailure;
/// Оплачено: экран очищает корзину и уходит на «Заказ оформлен».
@override@JsonKey() final  bool paid;

/// Create a copy of CardPaymentState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CardPaymentStateCopyWith<_CardPaymentState> get copyWith => __$CardPaymentStateCopyWithImpl<_CardPaymentState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CardPaymentState&&(identical(other.order, order) || other.order == order)&&(identical(other.loadFailure, loadFailure) || other.loadFailure == loadFailure)&&(identical(other.numberError, numberError) || other.numberError == numberError)&&(identical(other.expiryError, expiryError) || other.expiryError == expiryError)&&(identical(other.cvvError, cvvError) || other.cvvError == cvvError)&&(identical(other.isPaying, isPaying) || other.isPaying == isPaying)&&(identical(other.declined, declined) || other.declined == declined)&&(identical(other.payFailure, payFailure) || other.payFailure == payFailure)&&(identical(other.paid, paid) || other.paid == paid));
}


@override
int get hashCode {
    return Object.hash(runtimeType,order,loadFailure,numberError,expiryError,cvvError,isPaying,declined,payFailure,paid);
}

@override
String toString() {
    return 'CardPaymentState(order: $order, loadFailure: $loadFailure, numberError: $numberError, expiryError: $expiryError, cvvError: $cvvError, isPaying: $isPaying, declined: $declined, payFailure: $payFailure, paid: $paid)';
}


}

/// @nodoc
abstract mixin class _$CardPaymentStateCopyWith<$Res> implements $CardPaymentStateCopyWith<$Res> {
  factory _$CardPaymentStateCopyWith(_CardPaymentState value, $Res Function(_CardPaymentState) _then) = __$CardPaymentStateCopyWithImpl;
@override @useResult
$Res call({
 Order? order, Failure? loadFailure, CardFieldError? numberError, CardFieldError? expiryError, CardFieldError? cvvError, bool isPaying, bool declined, Failure? payFailure, bool paid
});


@override $OrderCopyWith<$Res>? get order;

}
/// @nodoc
class __$CardPaymentStateCopyWithImpl<$Res>
    implements _$CardPaymentStateCopyWith<$Res> {
  __$CardPaymentStateCopyWithImpl(this._self, this._then);

  final _CardPaymentState _self;
  final $Res Function(_CardPaymentState) _then;

/// Create a copy of CardPaymentState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? order = freezed,Object? loadFailure = freezed,Object? numberError = freezed,Object? expiryError = freezed,Object? cvvError = freezed,Object? isPaying = null,Object? declined = null,Object? payFailure = freezed,Object? paid = null,}) {
  return _then(_CardPaymentState(
order: freezed == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as Order?,loadFailure: freezed == loadFailure ? _self.loadFailure : loadFailure // ignore: cast_nullable_to_non_nullable
as Failure?,numberError: freezed == numberError ? _self.numberError : numberError // ignore: cast_nullable_to_non_nullable
as CardFieldError?,expiryError: freezed == expiryError ? _self.expiryError : expiryError // ignore: cast_nullable_to_non_nullable
as CardFieldError?,cvvError: freezed == cvvError ? _self.cvvError : cvvError // ignore: cast_nullable_to_non_nullable
as CardFieldError?,isPaying: null == isPaying ? _self.isPaying : isPaying // ignore: cast_nullable_to_non_nullable
as bool,declined: null == declined ? _self.declined : declined // ignore: cast_nullable_to_non_nullable
as bool,payFailure: freezed == payFailure ? _self.payFailure : payFailure // ignore: cast_nullable_to_non_nullable
as Failure?,paid: null == paid ? _self.paid : paid // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of CardPaymentState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrderCopyWith<$Res>? get order {
    if (_self.order == null) {
    return null;
  }

  return $OrderCopyWith<$Res>(_self.order!, (value) {
    return _then(_self.copyWith(order: value));
  });
}
}

// dart format on
