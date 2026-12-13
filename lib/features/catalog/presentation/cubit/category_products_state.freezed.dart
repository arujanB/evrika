// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'category_products_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CategoryProductsState {

 String get categoryId;/// Нужна, чтобы знать источник товаров. `null`, пока не загрузилась.
 Category? get category; List<Product> get items;/// Грузится первая страница (при первом открытии или обновлении).
 bool get isLoading;/// Грузится следующая страница — индикатор внизу списка.
 bool get isLoadingMore; bool get hasMore;/// Номер следующей страницы (с 0).
 int get nextPage;/// Ошибка, когда показать нечего.
 Failure? get failure;/// Не догрузилась следующая страница — внизу «Повторить».
 Failure? get loadMoreFailure; bool get isOffline; DateTime? get updatedAt;
/// Create a copy of CategoryProductsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategoryProductsStateCopyWith<CategoryProductsState> get copyWith => _$CategoryProductsStateCopyWithImpl<CategoryProductsState>(this as CategoryProductsState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CategoryProductsState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoryProductsState&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId)&&(identical(other.category, _this.category) || other.category == _this.category)&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.isLoading, _this.isLoading) || other.isLoading == _this.isLoading)&&(identical(other.isLoadingMore, _this.isLoadingMore) || other.isLoadingMore == _this.isLoadingMore)&&(identical(other.hasMore, _this.hasMore) || other.hasMore == _this.hasMore)&&(identical(other.nextPage, _this.nextPage) || other.nextPage == _this.nextPage)&&(identical(other.failure, _this.failure) || other.failure == _this.failure)&&(identical(other.loadMoreFailure, _this.loadMoreFailure) || other.loadMoreFailure == _this.loadMoreFailure)&&(identical(other.isOffline, _this.isOffline) || other.isOffline == _this.isOffline)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}


@override
int get hashCode {
  final _this = this as CategoryProductsState;
  return Object.hash(runtimeType,_this.categoryId,_this.category,const DeepCollectionEquality().hash(_this.items),_this.isLoading,_this.isLoadingMore,_this.hasMore,_this.nextPage,_this.failure,_this.loadMoreFailure,_this.isOffline,_this.updatedAt);
}

@override
String toString() {
  final _this = this as CategoryProductsState;
  return 'CategoryProductsState(categoryId: ${_this.categoryId}, category: ${_this.category}, items: ${_this.items}, isLoading: ${_this.isLoading}, isLoadingMore: ${_this.isLoadingMore}, hasMore: ${_this.hasMore}, nextPage: ${_this.nextPage}, failure: ${_this.failure}, loadMoreFailure: ${_this.loadMoreFailure}, isOffline: ${_this.isOffline}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $CategoryProductsStateCopyWith<$Res>  {
  factory $CategoryProductsStateCopyWith(CategoryProductsState value, $Res Function(CategoryProductsState) _then) = _$CategoryProductsStateCopyWithImpl;
@useResult
$Res call({
 String categoryId, Category? category, List<Product> items, bool isLoading, bool isLoadingMore, bool hasMore, int nextPage, Failure? failure, Failure? loadMoreFailure, bool isOffline, DateTime? updatedAt
});


$CategoryCopyWith<$Res>? get category;

}
/// @nodoc
class _$CategoryProductsStateCopyWithImpl<$Res>
    implements $CategoryProductsStateCopyWith<$Res> {
  _$CategoryProductsStateCopyWithImpl(this._self, this._then);

  final CategoryProductsState _self;
  final $Res Function(CategoryProductsState) _then;

/// Create a copy of CategoryProductsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? categoryId = null,Object? category = freezed,Object? items = null,Object? isLoading = null,Object? isLoadingMore = null,Object? hasMore = null,Object? nextPage = null,Object? failure = freezed,Object? loadMoreFailure = freezed,Object? isOffline = null,Object? updatedAt = freezed,}) {
  return _then(CategoryProductsState(
categoryId: null == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as Category?,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<Product>,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isLoadingMore: null == isLoadingMore ? _self.isLoadingMore : isLoadingMore // ignore: cast_nullable_to_non_nullable
as bool,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,nextPage: null == nextPage ? _self.nextPage : nextPage // ignore: cast_nullable_to_non_nullable
as int,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,loadMoreFailure: freezed == loadMoreFailure ? _self.loadMoreFailure : loadMoreFailure // ignore: cast_nullable_to_non_nullable
as Failure?,isOffline: null == isOffline ? _self.isOffline : isOffline // ignore: cast_nullable_to_non_nullable
as bool,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
/// Create a copy of CategoryProductsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CategoryCopyWith<$Res>? get category {
    if (_self.category == null) {
    return null;
  }

  return $CategoryCopyWith<$Res>(_self.category!, (value) {
    return _then(_self.copyWith(category: value));
  });
}
}


/// Adds pattern-matching-related methods to [CategoryProductsState].
extension CategoryProductsStatePatterns on CategoryProductsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CategoryProductsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CategoryProductsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CategoryProductsState value)  $default,){
final _that = this;
switch (_that) {
case _CategoryProductsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CategoryProductsState value)?  $default,){
final _that = this;
switch (_that) {
case _CategoryProductsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String categoryId,  Category? category,  List<Product> items,  bool isLoading,  bool isLoadingMore,  bool hasMore,  int nextPage,  Failure? failure,  Failure? loadMoreFailure,  bool isOffline,  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CategoryProductsState() when $default != null:
return $default(_that.categoryId,_that.category,_that.items,_that.isLoading,_that.isLoadingMore,_that.hasMore,_that.nextPage,_that.failure,_that.loadMoreFailure,_that.isOffline,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String categoryId,  Category? category,  List<Product> items,  bool isLoading,  bool isLoadingMore,  bool hasMore,  int nextPage,  Failure? failure,  Failure? loadMoreFailure,  bool isOffline,  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _CategoryProductsState():
return $default(_that.categoryId,_that.category,_that.items,_that.isLoading,_that.isLoadingMore,_that.hasMore,_that.nextPage,_that.failure,_that.loadMoreFailure,_that.isOffline,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String categoryId,  Category? category,  List<Product> items,  bool isLoading,  bool isLoadingMore,  bool hasMore,  int nextPage,  Failure? failure,  Failure? loadMoreFailure,  bool isOffline,  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _CategoryProductsState() when $default != null:
return $default(_that.categoryId,_that.category,_that.items,_that.isLoading,_that.isLoadingMore,_that.hasMore,_that.nextPage,_that.failure,_that.loadMoreFailure,_that.isOffline,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc


class _CategoryProductsState implements CategoryProductsState {
  const _CategoryProductsState({this.categoryId = '', this.category,  List<Product> items = const <Product>[], this.isLoading = false, this.isLoadingMore = false, this.hasMore = false, this.nextPage = 0, this.failure, this.loadMoreFailure, this.isOffline = false, this.updatedAt}): _items = items;
  

@override@JsonKey() final  String categoryId;
/// Нужна, чтобы знать источник товаров. `null`, пока не загрузилась.
@override final  Category? category;
 final  List<Product> _items;
@override@JsonKey() List<Product> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

/// Грузится первая страница (при первом открытии или обновлении).
@override@JsonKey() final  bool isLoading;
/// Грузится следующая страница — индикатор внизу списка.
@override@JsonKey() final  bool isLoadingMore;
@override@JsonKey() final  bool hasMore;
/// Номер следующей страницы (с 0).
@override@JsonKey() final  int nextPage;
/// Ошибка, когда показать нечего.
@override final  Failure? failure;
/// Не догрузилась следующая страница — внизу «Повторить».
@override final  Failure? loadMoreFailure;
@override@JsonKey() final  bool isOffline;
@override final  DateTime? updatedAt;

/// Create a copy of CategoryProductsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CategoryProductsStateCopyWith<_CategoryProductsState> get copyWith => __$CategoryProductsStateCopyWithImpl<_CategoryProductsState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CategoryProductsState&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.category, category) || other.category == category)&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isLoadingMore, isLoadingMore) || other.isLoadingMore == isLoadingMore)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore)&&(identical(other.nextPage, nextPage) || other.nextPage == nextPage)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.loadMoreFailure, loadMoreFailure) || other.loadMoreFailure == loadMoreFailure)&&(identical(other.isOffline, isOffline) || other.isOffline == isOffline)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,categoryId,category,const DeepCollectionEquality().hash(_items),isLoading,isLoadingMore,hasMore,nextPage,failure,loadMoreFailure,isOffline,updatedAt);
}

@override
String toString() {
    return 'CategoryProductsState(categoryId: $categoryId, category: $category, items: $items, isLoading: $isLoading, isLoadingMore: $isLoadingMore, hasMore: $hasMore, nextPage: $nextPage, failure: $failure, loadMoreFailure: $loadMoreFailure, isOffline: $isOffline, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$CategoryProductsStateCopyWith<$Res> implements $CategoryProductsStateCopyWith<$Res> {
  factory _$CategoryProductsStateCopyWith(_CategoryProductsState value, $Res Function(_CategoryProductsState) _then) = __$CategoryProductsStateCopyWithImpl;
@override @useResult
$Res call({
 String categoryId, Category? category, List<Product> items, bool isLoading, bool isLoadingMore, bool hasMore, int nextPage, Failure? failure, Failure? loadMoreFailure, bool isOffline, DateTime? updatedAt
});


@override $CategoryCopyWith<$Res>? get category;

}
/// @nodoc
class __$CategoryProductsStateCopyWithImpl<$Res>
    implements _$CategoryProductsStateCopyWith<$Res> {
  __$CategoryProductsStateCopyWithImpl(this._self, this._then);

  final _CategoryProductsState _self;
  final $Res Function(_CategoryProductsState) _then;

/// Create a copy of CategoryProductsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? categoryId = null,Object? category = freezed,Object? items = null,Object? isLoading = null,Object? isLoadingMore = null,Object? hasMore = null,Object? nextPage = null,Object? failure = freezed,Object? loadMoreFailure = freezed,Object? isOffline = null,Object? updatedAt = freezed,}) {
  return _then(_CategoryProductsState(
categoryId: null == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as Category?,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<Product>,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isLoadingMore: null == isLoadingMore ? _self.isLoadingMore : isLoadingMore // ignore: cast_nullable_to_non_nullable
as bool,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,nextPage: null == nextPage ? _self.nextPage : nextPage // ignore: cast_nullable_to_non_nullable
as int,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,loadMoreFailure: freezed == loadMoreFailure ? _self.loadMoreFailure : loadMoreFailure // ignore: cast_nullable_to_non_nullable
as Failure?,isOffline: null == isOffline ? _self.isOffline : isOffline // ignore: cast_nullable_to_non_nullable
as bool,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

/// Create a copy of CategoryProductsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CategoryCopyWith<$Res>? get category {
    if (_self.category == null) {
    return null;
  }

  return $CategoryCopyWith<$Res>(_self.category!, (value) {
    return _then(_self.copyWith(category: value));
  });
}
}

// dart format on
