// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notification_draft.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NotificationDraft {

 int get userId; NotificationKind get kind; String? get orderId; String? get link;
/// Create a copy of NotificationDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationDraftCopyWith<NotificationDraft> get copyWith => _$NotificationDraftCopyWithImpl<NotificationDraft>(this as NotificationDraft, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as NotificationDraft;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationDraft&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.orderId, _this.orderId) || other.orderId == _this.orderId)&&(identical(other.link, _this.link) || other.link == _this.link));
}


@override
int get hashCode {
  final _this = this as NotificationDraft;
  return Object.hash(runtimeType,_this.userId,_this.kind,_this.orderId,_this.link);
}

@override
String toString() {
  final _this = this as NotificationDraft;
  return 'NotificationDraft(userId: ${_this.userId}, kind: ${_this.kind}, orderId: ${_this.orderId}, link: ${_this.link})';
}


}

/// @nodoc
abstract mixin class $NotificationDraftCopyWith<$Res>  {
  factory $NotificationDraftCopyWith(NotificationDraft value, $Res Function(NotificationDraft) _then) = _$NotificationDraftCopyWithImpl;
@useResult
$Res call({
 int userId, NotificationKind kind, String? orderId, String? link
});




}
/// @nodoc
class _$NotificationDraftCopyWithImpl<$Res>
    implements $NotificationDraftCopyWith<$Res> {
  _$NotificationDraftCopyWithImpl(this._self, this._then);

  final NotificationDraft _self;
  final $Res Function(NotificationDraft) _then;

/// Create a copy of NotificationDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? userId = null,Object? kind = null,Object? orderId = freezed,Object? link = freezed,}) {
  return _then(NotificationDraft(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as NotificationKind,orderId: freezed == orderId ? _self.orderId : orderId // ignore: cast_nullable_to_non_nullable
as String?,link: freezed == link ? _self.link : link // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [NotificationDraft].
extension NotificationDraftPatterns on NotificationDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NotificationDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NotificationDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NotificationDraft value)  $default,){
final _that = this;
switch (_that) {
case _NotificationDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NotificationDraft value)?  $default,){
final _that = this;
switch (_that) {
case _NotificationDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int userId,  NotificationKind kind,  String? orderId,  String? link)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NotificationDraft() when $default != null:
return $default(_that.userId,_that.kind,_that.orderId,_that.link);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int userId,  NotificationKind kind,  String? orderId,  String? link)  $default,) {final _that = this;
switch (_that) {
case _NotificationDraft():
return $default(_that.userId,_that.kind,_that.orderId,_that.link);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int userId,  NotificationKind kind,  String? orderId,  String? link)?  $default,) {final _that = this;
switch (_that) {
case _NotificationDraft() when $default != null:
return $default(_that.userId,_that.kind,_that.orderId,_that.link);case _:
  return null;

}
}

}

/// @nodoc


class _NotificationDraft implements NotificationDraft {
  const _NotificationDraft({required this.userId, required this.kind, this.orderId, this.link});
  

@override final  int userId;
@override final  NotificationKind kind;
@override final  String? orderId;
@override final  String? link;

/// Create a copy of NotificationDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotificationDraftCopyWith<_NotificationDraft> get copyWith => __$NotificationDraftCopyWithImpl<_NotificationDraft>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotificationDraft&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.orderId, orderId) || other.orderId == orderId)&&(identical(other.link, link) || other.link == link));
}


@override
int get hashCode {
    return Object.hash(runtimeType,userId,kind,orderId,link);
}

@override
String toString() {
    return 'NotificationDraft(userId: $userId, kind: $kind, orderId: $orderId, link: $link)';
}


}

/// @nodoc
abstract mixin class _$NotificationDraftCopyWith<$Res> implements $NotificationDraftCopyWith<$Res> {
  factory _$NotificationDraftCopyWith(_NotificationDraft value, $Res Function(_NotificationDraft) _then) = __$NotificationDraftCopyWithImpl;
@override @useResult
$Res call({
 int userId, NotificationKind kind, String? orderId, String? link
});




}
/// @nodoc
class __$NotificationDraftCopyWithImpl<$Res>
    implements _$NotificationDraftCopyWith<$Res> {
  __$NotificationDraftCopyWithImpl(this._self, this._then);

  final _NotificationDraft _self;
  final $Res Function(_NotificationDraft) _then;

/// Create a copy of NotificationDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? userId = null,Object? kind = null,Object? orderId = freezed,Object? link = freezed,}) {
  return _then(_NotificationDraft(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as NotificationKind,orderId: freezed == orderId ? _self.orderId : orderId // ignore: cast_nullable_to_non_nullable
as String?,link: freezed == link ? _self.link : link // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
