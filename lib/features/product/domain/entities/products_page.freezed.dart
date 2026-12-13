// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'products_page.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProductsPage {

 List<Product> get items; bool get hasMore;
/// Create a copy of ProductsPage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductsPageCopyWith<ProductsPage> get copyWith => _$ProductsPageCopyWithImpl<ProductsPage>(this as ProductsPage, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ProductsPage;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductsPage&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.hasMore, _this.hasMore) || other.hasMore == _this.hasMore));
}


@override
int get hashCode {
  final _this = this as ProductsPage;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items),_this.hasMore);
}

@override
String toString() {
  final _this = this as ProductsPage;
  return 'ProductsPage(items: ${_this.items}, hasMore: ${_this.hasMore})';
}


}

/// @nodoc
abstract mixin class $ProductsPageCopyWith<$Res>  {
  factory $ProductsPageCopyWith(ProductsPage value, $Res Function(ProductsPage) _then) = _$ProductsPageCopyWithImpl;
@useResult
$Res call({
 List<Product> items, bool hasMore
});




}
/// @nodoc
class _$ProductsPageCopyWithImpl<$Res>
    implements $ProductsPageCopyWith<$Res> {
  _$ProductsPageCopyWithImpl(this._self, this._then);

  final ProductsPage _self;
  final $Res Function(ProductsPage) _then;

/// Create a copy of ProductsPage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? hasMore = null,}) {
  return _then(ProductsPage(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<Product>,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductsPage].
extension ProductsPagePatterns on ProductsPage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductsPage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductsPage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductsPage value)  $default,){
final _that = this;
switch (_that) {
case _ProductsPage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductsPage value)?  $default,){
final _that = this;
switch (_that) {
case _ProductsPage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Product> items,  bool hasMore)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductsPage() when $default != null:
return $default(_that.items,_that.hasMore);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Product> items,  bool hasMore)  $default,) {final _that = this;
switch (_that) {
case _ProductsPage():
return $default(_that.items,_that.hasMore);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Product> items,  bool hasMore)?  $default,) {final _that = this;
switch (_that) {
case _ProductsPage() when $default != null:
return $default(_that.items,_that.hasMore);case _:
  return null;

}
}

}

/// @nodoc


class _ProductsPage implements ProductsPage {
  const _ProductsPage({required  List<Product> items, required this.hasMore}): _items = items;
  

 final  List<Product> _items;
@override List<Product> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  bool hasMore;

/// Create a copy of ProductsPage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductsPageCopyWith<_ProductsPage> get copyWith => __$ProductsPageCopyWithImpl<_ProductsPage>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductsPage&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),hasMore);
}

@override
String toString() {
    return 'ProductsPage(items: $items, hasMore: $hasMore)';
}


}

/// @nodoc
abstract mixin class _$ProductsPageCopyWith<$Res> implements $ProductsPageCopyWith<$Res> {
  factory _$ProductsPageCopyWith(_ProductsPage value, $Res Function(_ProductsPage) _then) = __$ProductsPageCopyWithImpl;
@override @useResult
$Res call({
 List<Product> items, bool hasMore
});




}
/// @nodoc
class __$ProductsPageCopyWithImpl<$Res>
    implements _$ProductsPageCopyWith<$Res> {
  __$ProductsPageCopyWithImpl(this._self, this._then);

  final _ProductsPage _self;
  final $Res Function(_ProductsPage) _then;

/// Create a copy of ProductsPage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? hasMore = null,}) {
  return _then(_ProductsPage(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<Product>,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
