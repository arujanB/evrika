// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'checkout_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CheckoutState {

/// Конфиг и магазины. `null` — ещё не загрузили.
 CheckoutOptions? get options; bool get isLoading;/// Не удалось загрузить [options] (например, нет сети).
 Failure? get loadFailure; DeliveryType get deliveryType; int? get storeId; PaymentMethod get paymentMethod;/// Что не так с формой; показываем после нажатия «Подтвердить».
 OrderDraftError? get draftError;/// Заказ создаётся: кнопка неактивна, повторный вызов игнорируется.
 bool get isSubmitting;/// Ошибка создания заказа — для SnackBar.
 Failure? get submitFailure;/// Заказ создан: экран переходит к оплате или к «Заказ оформлен».
 Order? get placedOrder;
/// Create a copy of CheckoutState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CheckoutStateCopyWith<CheckoutState> get copyWith => _$CheckoutStateCopyWithImpl<CheckoutState>(this as CheckoutState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CheckoutState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CheckoutState&&(identical(other.options, _this.options) || other.options == _this.options)&&(identical(other.isLoading, _this.isLoading) || other.isLoading == _this.isLoading)&&(identical(other.loadFailure, _this.loadFailure) || other.loadFailure == _this.loadFailure)&&(identical(other.deliveryType, _this.deliveryType) || other.deliveryType == _this.deliveryType)&&(identical(other.storeId, _this.storeId) || other.storeId == _this.storeId)&&(identical(other.paymentMethod, _this.paymentMethod) || other.paymentMethod == _this.paymentMethod)&&(identical(other.draftError, _this.draftError) || other.draftError == _this.draftError)&&(identical(other.isSubmitting, _this.isSubmitting) || other.isSubmitting == _this.isSubmitting)&&(identical(other.submitFailure, _this.submitFailure) || other.submitFailure == _this.submitFailure)&&(identical(other.placedOrder, _this.placedOrder) || other.placedOrder == _this.placedOrder));
}


@override
int get hashCode {
  final _this = this as CheckoutState;
  return Object.hash(runtimeType,_this.options,_this.isLoading,_this.loadFailure,_this.deliveryType,_this.storeId,_this.paymentMethod,_this.draftError,_this.isSubmitting,_this.submitFailure,_this.placedOrder);
}

@override
String toString() {
  final _this = this as CheckoutState;
  return 'CheckoutState(options: ${_this.options}, isLoading: ${_this.isLoading}, loadFailure: ${_this.loadFailure}, deliveryType: ${_this.deliveryType}, storeId: ${_this.storeId}, paymentMethod: ${_this.paymentMethod}, draftError: ${_this.draftError}, isSubmitting: ${_this.isSubmitting}, submitFailure: ${_this.submitFailure}, placedOrder: ${_this.placedOrder})';
}


}

/// @nodoc
abstract mixin class $CheckoutStateCopyWith<$Res>  {
  factory $CheckoutStateCopyWith(CheckoutState value, $Res Function(CheckoutState) _then) = _$CheckoutStateCopyWithImpl;
@useResult
$Res call({
 CheckoutOptions? options, bool isLoading, Failure? loadFailure, DeliveryType deliveryType, int? storeId, PaymentMethod paymentMethod, OrderDraftError? draftError, bool isSubmitting, Failure? submitFailure, Order? placedOrder
});


$CheckoutOptionsCopyWith<$Res>? get options;$OrderCopyWith<$Res>? get placedOrder;

}
/// @nodoc
class _$CheckoutStateCopyWithImpl<$Res>
    implements $CheckoutStateCopyWith<$Res> {
  _$CheckoutStateCopyWithImpl(this._self, this._then);

  final CheckoutState _self;
  final $Res Function(CheckoutState) _then;

/// Create a copy of CheckoutState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? options = freezed,Object? isLoading = null,Object? loadFailure = freezed,Object? deliveryType = null,Object? storeId = freezed,Object? paymentMethod = null,Object? draftError = freezed,Object? isSubmitting = null,Object? submitFailure = freezed,Object? placedOrder = freezed,}) {
  return _then(CheckoutState(
options: freezed == options ? _self.options : options // ignore: cast_nullable_to_non_nullable
as CheckoutOptions?,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,loadFailure: freezed == loadFailure ? _self.loadFailure : loadFailure // ignore: cast_nullable_to_non_nullable
as Failure?,deliveryType: null == deliveryType ? _self.deliveryType : deliveryType // ignore: cast_nullable_to_non_nullable
as DeliveryType,storeId: freezed == storeId ? _self.storeId : storeId // ignore: cast_nullable_to_non_nullable
as int?,paymentMethod: null == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as PaymentMethod,draftError: freezed == draftError ? _self.draftError : draftError // ignore: cast_nullable_to_non_nullable
as OrderDraftError?,isSubmitting: null == isSubmitting ? _self.isSubmitting : isSubmitting // ignore: cast_nullable_to_non_nullable
as bool,submitFailure: freezed == submitFailure ? _self.submitFailure : submitFailure // ignore: cast_nullable_to_non_nullable
as Failure?,placedOrder: freezed == placedOrder ? _self.placedOrder : placedOrder // ignore: cast_nullable_to_non_nullable
as Order?,
  ));
}
/// Create a copy of CheckoutState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CheckoutOptionsCopyWith<$Res>? get options {
    if (_self.options == null) {
    return null;
  }

  return $CheckoutOptionsCopyWith<$Res>(_self.options!, (value) {
    return _then(_self.copyWith(options: value));
  });
}/// Create a copy of CheckoutState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrderCopyWith<$Res>? get placedOrder {
    if (_self.placedOrder == null) {
    return null;
  }

  return $OrderCopyWith<$Res>(_self.placedOrder!, (value) {
    return _then(_self.copyWith(placedOrder: value));
  });
}
}


/// Adds pattern-matching-related methods to [CheckoutState].
extension CheckoutStatePatterns on CheckoutState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CheckoutState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CheckoutState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CheckoutState value)  $default,){
final _that = this;
switch (_that) {
case _CheckoutState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CheckoutState value)?  $default,){
final _that = this;
switch (_that) {
case _CheckoutState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CheckoutOptions? options,  bool isLoading,  Failure? loadFailure,  DeliveryType deliveryType,  int? storeId,  PaymentMethod paymentMethod,  OrderDraftError? draftError,  bool isSubmitting,  Failure? submitFailure,  Order? placedOrder)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CheckoutState() when $default != null:
return $default(_that.options,_that.isLoading,_that.loadFailure,_that.deliveryType,_that.storeId,_that.paymentMethod,_that.draftError,_that.isSubmitting,_that.submitFailure,_that.placedOrder);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CheckoutOptions? options,  bool isLoading,  Failure? loadFailure,  DeliveryType deliveryType,  int? storeId,  PaymentMethod paymentMethod,  OrderDraftError? draftError,  bool isSubmitting,  Failure? submitFailure,  Order? placedOrder)  $default,) {final _that = this;
switch (_that) {
case _CheckoutState():
return $default(_that.options,_that.isLoading,_that.loadFailure,_that.deliveryType,_that.storeId,_that.paymentMethod,_that.draftError,_that.isSubmitting,_that.submitFailure,_that.placedOrder);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CheckoutOptions? options,  bool isLoading,  Failure? loadFailure,  DeliveryType deliveryType,  int? storeId,  PaymentMethod paymentMethod,  OrderDraftError? draftError,  bool isSubmitting,  Failure? submitFailure,  Order? placedOrder)?  $default,) {final _that = this;
switch (_that) {
case _CheckoutState() when $default != null:
return $default(_that.options,_that.isLoading,_that.loadFailure,_that.deliveryType,_that.storeId,_that.paymentMethod,_that.draftError,_that.isSubmitting,_that.submitFailure,_that.placedOrder);case _:
  return null;

}
}

}

/// @nodoc


class _CheckoutState extends CheckoutState {
  const _CheckoutState({this.options, this.isLoading = false, this.loadFailure, this.deliveryType = DeliveryType.pickup, this.storeId, this.paymentMethod = PaymentMethod.card, this.draftError, this.isSubmitting = false, this.submitFailure, this.placedOrder}): super._();
  

/// Конфиг и магазины. `null` — ещё не загрузили.
@override final  CheckoutOptions? options;
@override@JsonKey() final  bool isLoading;
/// Не удалось загрузить [options] (например, нет сети).
@override final  Failure? loadFailure;
@override@JsonKey() final  DeliveryType deliveryType;
@override final  int? storeId;
@override@JsonKey() final  PaymentMethod paymentMethod;
/// Что не так с формой; показываем после нажатия «Подтвердить».
@override final  OrderDraftError? draftError;
/// Заказ создаётся: кнопка неактивна, повторный вызов игнорируется.
@override@JsonKey() final  bool isSubmitting;
/// Ошибка создания заказа — для SnackBar.
@override final  Failure? submitFailure;
/// Заказ создан: экран переходит к оплате или к «Заказ оформлен».
@override final  Order? placedOrder;

/// Create a copy of CheckoutState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CheckoutStateCopyWith<_CheckoutState> get copyWith => __$CheckoutStateCopyWithImpl<_CheckoutState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CheckoutState&&(identical(other.options, options) || other.options == options)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.loadFailure, loadFailure) || other.loadFailure == loadFailure)&&(identical(other.deliveryType, deliveryType) || other.deliveryType == deliveryType)&&(identical(other.storeId, storeId) || other.storeId == storeId)&&(identical(other.paymentMethod, paymentMethod) || other.paymentMethod == paymentMethod)&&(identical(other.draftError, draftError) || other.draftError == draftError)&&(identical(other.isSubmitting, isSubmitting) || other.isSubmitting == isSubmitting)&&(identical(other.submitFailure, submitFailure) || other.submitFailure == submitFailure)&&(identical(other.placedOrder, placedOrder) || other.placedOrder == placedOrder));
}


@override
int get hashCode {
    return Object.hash(runtimeType,options,isLoading,loadFailure,deliveryType,storeId,paymentMethod,draftError,isSubmitting,submitFailure,placedOrder);
}

@override
String toString() {
    return 'CheckoutState(options: $options, isLoading: $isLoading, loadFailure: $loadFailure, deliveryType: $deliveryType, storeId: $storeId, paymentMethod: $paymentMethod, draftError: $draftError, isSubmitting: $isSubmitting, submitFailure: $submitFailure, placedOrder: $placedOrder)';
}


}

/// @nodoc
abstract mixin class _$CheckoutStateCopyWith<$Res> implements $CheckoutStateCopyWith<$Res> {
  factory _$CheckoutStateCopyWith(_CheckoutState value, $Res Function(_CheckoutState) _then) = __$CheckoutStateCopyWithImpl;
@override @useResult
$Res call({
 CheckoutOptions? options, bool isLoading, Failure? loadFailure, DeliveryType deliveryType, int? storeId, PaymentMethod paymentMethod, OrderDraftError? draftError, bool isSubmitting, Failure? submitFailure, Order? placedOrder
});


@override $CheckoutOptionsCopyWith<$Res>? get options;@override $OrderCopyWith<$Res>? get placedOrder;

}
/// @nodoc
class __$CheckoutStateCopyWithImpl<$Res>
    implements _$CheckoutStateCopyWith<$Res> {
  __$CheckoutStateCopyWithImpl(this._self, this._then);

  final _CheckoutState _self;
  final $Res Function(_CheckoutState) _then;

/// Create a copy of CheckoutState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? options = freezed,Object? isLoading = null,Object? loadFailure = freezed,Object? deliveryType = null,Object? storeId = freezed,Object? paymentMethod = null,Object? draftError = freezed,Object? isSubmitting = null,Object? submitFailure = freezed,Object? placedOrder = freezed,}) {
  return _then(_CheckoutState(
options: freezed == options ? _self.options : options // ignore: cast_nullable_to_non_nullable
as CheckoutOptions?,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,loadFailure: freezed == loadFailure ? _self.loadFailure : loadFailure // ignore: cast_nullable_to_non_nullable
as Failure?,deliveryType: null == deliveryType ? _self.deliveryType : deliveryType // ignore: cast_nullable_to_non_nullable
as DeliveryType,storeId: freezed == storeId ? _self.storeId : storeId // ignore: cast_nullable_to_non_nullable
as int?,paymentMethod: null == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as PaymentMethod,draftError: freezed == draftError ? _self.draftError : draftError // ignore: cast_nullable_to_non_nullable
as OrderDraftError?,isSubmitting: null == isSubmitting ? _self.isSubmitting : isSubmitting // ignore: cast_nullable_to_non_nullable
as bool,submitFailure: freezed == submitFailure ? _self.submitFailure : submitFailure // ignore: cast_nullable_to_non_nullable
as Failure?,placedOrder: freezed == placedOrder ? _self.placedOrder : placedOrder // ignore: cast_nullable_to_non_nullable
as Order?,
  ));
}

/// Create a copy of CheckoutState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CheckoutOptionsCopyWith<$Res>? get options {
    if (_self.options == null) {
    return null;
  }

  return $CheckoutOptionsCopyWith<$Res>(_self.options!, (value) {
    return _then(_self.copyWith(options: value));
  });
}/// Create a copy of CheckoutState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrderCopyWith<$Res>? get placedOrder {
    if (_self.placedOrder == null) {
    return null;
  }

  return $OrderCopyWith<$Res>(_self.placedOrder!, (value) {
    return _then(_self.copyWith(placedOrder: value));
  });
}
}

// dart format on
