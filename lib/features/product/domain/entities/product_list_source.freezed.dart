// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_list_source.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProductListSource {

 String get categoryId;
/// Create a copy of ProductListSource
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductListSourceCopyWith<ProductListSource> get copyWith => _$ProductListSourceCopyWithImpl<ProductListSource>(this as ProductListSource, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ProductListSource;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductListSource&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId));
}


@override
int get hashCode {
  final _this = this as ProductListSource;
  return Object.hash(runtimeType,_this.categoryId);
}

@override
String toString() {
  final _this = this as ProductListSource;
  return 'ProductListSource(categoryId: ${_this.categoryId})';
}


}

/// @nodoc
abstract mixin class $ProductListSourceCopyWith<$Res>  {
  factory $ProductListSourceCopyWith(ProductListSource value, $Res Function(ProductListSource) _then) = _$ProductListSourceCopyWithImpl;
@useResult
$Res call({
 String categoryId
});




}
/// @nodoc
class _$ProductListSourceCopyWithImpl<$Res>
    implements $ProductListSourceCopyWith<$Res> {
  _$ProductListSourceCopyWithImpl(this._self, this._then);

  final ProductListSource _self;
  final $Res Function(ProductListSource) _then;

/// Create a copy of ProductListSource
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? categoryId = null,}) {
  return _then(_self.copyWith(
categoryId: null == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductListSource].
extension ProductListSourcePatterns on ProductListSource {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( DummyJsonListSource value)?  dummyJson,TResult Function( EvrikaListSource value)?  evrika,required TResult orElse(),}){
final _that = this;
switch (_that) {
case DummyJsonListSource() when dummyJson != null:
return dummyJson(_that);case EvrikaListSource() when evrika != null:
return evrika(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( DummyJsonListSource value)  dummyJson,required TResult Function( EvrikaListSource value)  evrika,}){
final _that = this;
switch (_that) {
case DummyJsonListSource():
return dummyJson(_that);case EvrikaListSource():
return evrika(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( DummyJsonListSource value)?  dummyJson,TResult? Function( EvrikaListSource value)?  evrika,}){
final _that = this;
switch (_that) {
case DummyJsonListSource() when dummyJson != null:
return dummyJson(_that);case EvrikaListSource() when evrika != null:
return evrika(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String categoryId,  String slug)?  dummyJson,TResult Function( String categoryId)?  evrika,required TResult orElse(),}) {final _that = this;
switch (_that) {
case DummyJsonListSource() when dummyJson != null:
return dummyJson(_that.categoryId,_that.slug);case EvrikaListSource() when evrika != null:
return evrika(_that.categoryId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String categoryId,  String slug)  dummyJson,required TResult Function( String categoryId)  evrika,}) {final _that = this;
switch (_that) {
case DummyJsonListSource():
return dummyJson(_that.categoryId,_that.slug);case EvrikaListSource():
return evrika(_that.categoryId);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String categoryId,  String slug)?  dummyJson,TResult? Function( String categoryId)?  evrika,}) {final _that = this;
switch (_that) {
case DummyJsonListSource() when dummyJson != null:
return dummyJson(_that.categoryId,_that.slug);case EvrikaListSource() when evrika != null:
return evrika(_that.categoryId);case _:
  return null;

}
}

}

/// @nodoc


class DummyJsonListSource implements ProductListSource {
  const DummyJsonListSource({required this.categoryId, required this.slug});
  

@override final  String categoryId;
 final  String slug;

/// Create a copy of ProductListSource
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DummyJsonListSourceCopyWith<DummyJsonListSource> get copyWith => _$DummyJsonListSourceCopyWithImpl<DummyJsonListSource>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DummyJsonListSource&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.slug, slug) || other.slug == slug));
}


@override
int get hashCode {
    return Object.hash(runtimeType,categoryId,slug);
}

@override
String toString() {
    return 'ProductListSource.dummyJson(categoryId: $categoryId, slug: $slug)';
}


}

/// @nodoc
abstract mixin class $DummyJsonListSourceCopyWith<$Res> implements $ProductListSourceCopyWith<$Res> {
  factory $DummyJsonListSourceCopyWith(DummyJsonListSource value, $Res Function(DummyJsonListSource) _then) = _$DummyJsonListSourceCopyWithImpl;
@override @useResult
$Res call({
 String categoryId, String slug
});




}
/// @nodoc
class _$DummyJsonListSourceCopyWithImpl<$Res>
    implements $DummyJsonListSourceCopyWith<$Res> {
  _$DummyJsonListSourceCopyWithImpl(this._self, this._then);

  final DummyJsonListSource _self;
  final $Res Function(DummyJsonListSource) _then;

/// Create a copy of ProductListSource
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? categoryId = null,Object? slug = null,}) {
  return _then(DummyJsonListSource(
categoryId: null == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class EvrikaListSource implements ProductListSource {
  const EvrikaListSource({required this.categoryId});
  

@override final  String categoryId;

/// Create a copy of ProductListSource
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EvrikaListSourceCopyWith<EvrikaListSource> get copyWith => _$EvrikaListSourceCopyWithImpl<EvrikaListSource>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is EvrikaListSource&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,categoryId);
}

@override
String toString() {
    return 'ProductListSource.evrika(categoryId: $categoryId)';
}


}

/// @nodoc
abstract mixin class $EvrikaListSourceCopyWith<$Res> implements $ProductListSourceCopyWith<$Res> {
  factory $EvrikaListSourceCopyWith(EvrikaListSource value, $Res Function(EvrikaListSource) _then) = _$EvrikaListSourceCopyWithImpl;
@override @useResult
$Res call({
 String categoryId
});




}
/// @nodoc
class _$EvrikaListSourceCopyWithImpl<$Res>
    implements $EvrikaListSourceCopyWith<$Res> {
  _$EvrikaListSourceCopyWithImpl(this._self, this._then);

  final EvrikaListSource _self;
  final $Res Function(EvrikaListSource) _then;

/// Create a copy of ProductListSource
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? categoryId = null,}) {
  return _then(EvrikaListSource(
categoryId: null == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
