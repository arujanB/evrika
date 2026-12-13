// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notification_data_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NotificationDataDto {

 String get kind; String? get link;/// Номер заказа — строка, но вручную в mockapi могли записать числом.
@JsonKey(fromJson: _stringOrNull) String? get orderId;@JsonKey(fromJson: _stringOrNull) String? get shipmentId; String? get status; bool get isRead;
/// Create a copy of NotificationDataDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationDataDtoCopyWith<NotificationDataDto> get copyWith => _$NotificationDataDtoCopyWithImpl<NotificationDataDto>(this as NotificationDataDto, _$identity);

  /// Serializes this NotificationDataDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NotificationDataDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationDataDto&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.link, _this.link) || other.link == _this.link)&&(identical(other.orderId, _this.orderId) || other.orderId == _this.orderId)&&(identical(other.shipmentId, _this.shipmentId) || other.shipmentId == _this.shipmentId)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.isRead, _this.isRead) || other.isRead == _this.isRead));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NotificationDataDto;
  return Object.hash(runtimeType,_this.kind,_this.link,_this.orderId,_this.shipmentId,_this.status,_this.isRead);
}

@override
String toString() {
  final _this = this as NotificationDataDto;
  return 'NotificationDataDto(kind: ${_this.kind}, link: ${_this.link}, orderId: ${_this.orderId}, shipmentId: ${_this.shipmentId}, status: ${_this.status}, isRead: ${_this.isRead})';
}


}

/// @nodoc
abstract mixin class $NotificationDataDtoCopyWith<$Res>  {
  factory $NotificationDataDtoCopyWith(NotificationDataDto value, $Res Function(NotificationDataDto) _then) = _$NotificationDataDtoCopyWithImpl;
@useResult
$Res call({
 String kind, String? link,@JsonKey(fromJson: _stringOrNull) String? orderId,@JsonKey(fromJson: _stringOrNull) String? shipmentId, String? status, bool isRead
});




}
/// @nodoc
class _$NotificationDataDtoCopyWithImpl<$Res>
    implements $NotificationDataDtoCopyWith<$Res> {
  _$NotificationDataDtoCopyWithImpl(this._self, this._then);

  final NotificationDataDto _self;
  final $Res Function(NotificationDataDto) _then;

/// Create a copy of NotificationDataDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kind = null,Object? link = freezed,Object? orderId = freezed,Object? shipmentId = freezed,Object? status = freezed,Object? isRead = null,}) {
  return _then(NotificationDataDto(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,link: freezed == link ? _self.link : link // ignore: cast_nullable_to_non_nullable
as String?,orderId: freezed == orderId ? _self.orderId : orderId // ignore: cast_nullable_to_non_nullable
as String?,shipmentId: freezed == shipmentId ? _self.shipmentId : shipmentId // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,isRead: null == isRead ? _self.isRead : isRead // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [NotificationDataDto].
extension NotificationDataDtoPatterns on NotificationDataDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NotificationDataDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NotificationDataDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NotificationDataDto value)  $default,){
final _that = this;
switch (_that) {
case _NotificationDataDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NotificationDataDto value)?  $default,){
final _that = this;
switch (_that) {
case _NotificationDataDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String kind,  String? link, @JsonKey(fromJson: _stringOrNull)  String? orderId, @JsonKey(fromJson: _stringOrNull)  String? shipmentId,  String? status,  bool isRead)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NotificationDataDto() when $default != null:
return $default(_that.kind,_that.link,_that.orderId,_that.shipmentId,_that.status,_that.isRead);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String kind,  String? link, @JsonKey(fromJson: _stringOrNull)  String? orderId, @JsonKey(fromJson: _stringOrNull)  String? shipmentId,  String? status,  bool isRead)  $default,) {final _that = this;
switch (_that) {
case _NotificationDataDto():
return $default(_that.kind,_that.link,_that.orderId,_that.shipmentId,_that.status,_that.isRead);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String kind,  String? link, @JsonKey(fromJson: _stringOrNull)  String? orderId, @JsonKey(fromJson: _stringOrNull)  String? shipmentId,  String? status,  bool isRead)?  $default,) {final _that = this;
switch (_that) {
case _NotificationDataDto() when $default != null:
return $default(_that.kind,_that.link,_that.orderId,_that.shipmentId,_that.status,_that.isRead);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NotificationDataDto implements NotificationDataDto {
  const _NotificationDataDto({this.kind = '', this.link, @JsonKey(fromJson: _stringOrNull) this.orderId, @JsonKey(fromJson: _stringOrNull) this.shipmentId, this.status, this.isRead = false});
  factory _NotificationDataDto.fromJson(Map<String, dynamic> json) => _$NotificationDataDtoFromJson(json);

@override@JsonKey() final  String kind;
@override final  String? link;
/// Номер заказа — строка, но вручную в mockapi могли записать числом.
@override@JsonKey(fromJson: _stringOrNull) final  String? orderId;
@override@JsonKey(fromJson: _stringOrNull) final  String? shipmentId;
@override final  String? status;
@override@JsonKey() final  bool isRead;

/// Create a copy of NotificationDataDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotificationDataDtoCopyWith<_NotificationDataDto> get copyWith => __$NotificationDataDtoCopyWithImpl<_NotificationDataDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NotificationDataDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotificationDataDto&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.link, link) || other.link == link)&&(identical(other.orderId, orderId) || other.orderId == orderId)&&(identical(other.shipmentId, shipmentId) || other.shipmentId == shipmentId)&&(identical(other.status, status) || other.status == status)&&(identical(other.isRead, isRead) || other.isRead == isRead));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,kind,link,orderId,shipmentId,status,isRead);
}

@override
String toString() {
    return 'NotificationDataDto(kind: $kind, link: $link, orderId: $orderId, shipmentId: $shipmentId, status: $status, isRead: $isRead)';
}


}

/// @nodoc
abstract mixin class _$NotificationDataDtoCopyWith<$Res> implements $NotificationDataDtoCopyWith<$Res> {
  factory _$NotificationDataDtoCopyWith(_NotificationDataDto value, $Res Function(_NotificationDataDto) _then) = __$NotificationDataDtoCopyWithImpl;
@override @useResult
$Res call({
 String kind, String? link,@JsonKey(fromJson: _stringOrNull) String? orderId,@JsonKey(fromJson: _stringOrNull) String? shipmentId, String? status, bool isRead
});




}
/// @nodoc
class __$NotificationDataDtoCopyWithImpl<$Res>
    implements _$NotificationDataDtoCopyWith<$Res> {
  __$NotificationDataDtoCopyWithImpl(this._self, this._then);

  final _NotificationDataDto _self;
  final $Res Function(_NotificationDataDto) _then;

/// Create a copy of NotificationDataDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kind = null,Object? link = freezed,Object? orderId = freezed,Object? shipmentId = freezed,Object? status = freezed,Object? isRead = null,}) {
  return _then(_NotificationDataDto(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,link: freezed == link ? _self.link : link // ignore: cast_nullable_to_non_nullable
as String?,orderId: freezed == orderId ? _self.orderId : orderId // ignore: cast_nullable_to_non_nullable
as String?,shipmentId: freezed == shipmentId ? _self.shipmentId : shipmentId // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,isRead: null == isRead ? _self.isRead : isRead // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
