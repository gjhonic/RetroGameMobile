// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'game_page.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GamePage {

 List<GameListItem> get items; int get total; int get page; int get totalPages;
/// Create a copy of GamePage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GamePageCopyWith<GamePage> get copyWith => _$GamePageCopyWithImpl<GamePage>(this as GamePage, _$identity);

  /// Serializes this GamePage to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GamePage&&const DeepCollectionEquality().equals(other.items, items)&&(identical(other.total, total) || other.total == total)&&(identical(other.page, page) || other.page == page)&&(identical(other.totalPages, totalPages) || other.totalPages == totalPages));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(items),total,page,totalPages);

@override
String toString() {
  return 'GamePage(items: $items, total: $total, page: $page, totalPages: $totalPages)';
}


}

/// @nodoc
abstract mixin class $GamePageCopyWith<$Res>  {
  factory $GamePageCopyWith(GamePage value, $Res Function(GamePage) _then) = _$GamePageCopyWithImpl;
@useResult
$Res call({
 List<GameListItem> items, int total, int page, int totalPages
});




}
/// @nodoc
class _$GamePageCopyWithImpl<$Res>
    implements $GamePageCopyWith<$Res> {
  _$GamePageCopyWithImpl(this._self, this._then);

  final GamePage _self;
  final $Res Function(GamePage) _then;

/// Create a copy of GamePage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? total = null,Object? page = null,Object? totalPages = null,}) {
  return _then(_self.copyWith(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<GameListItem>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,totalPages: null == totalPages ? _self.totalPages : totalPages // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [GamePage].
extension GamePagePatterns on GamePage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GamePage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GamePage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GamePage value)  $default,){
final _that = this;
switch (_that) {
case _GamePage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GamePage value)?  $default,){
final _that = this;
switch (_that) {
case _GamePage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<GameListItem> items,  int total,  int page,  int totalPages)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GamePage() when $default != null:
return $default(_that.items,_that.total,_that.page,_that.totalPages);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<GameListItem> items,  int total,  int page,  int totalPages)  $default,) {final _that = this;
switch (_that) {
case _GamePage():
return $default(_that.items,_that.total,_that.page,_that.totalPages);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<GameListItem> items,  int total,  int page,  int totalPages)?  $default,) {final _that = this;
switch (_that) {
case _GamePage() when $default != null:
return $default(_that.items,_that.total,_that.page,_that.totalPages);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GamePage implements GamePage {
  const _GamePage({required final  List<GameListItem> items, required this.total, required this.page, required this.totalPages}): _items = items;
  factory _GamePage.fromJson(Map<String, dynamic> json) => _$GamePageFromJson(json);

 final  List<GameListItem> _items;
@override List<GameListItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  int total;
@override final  int page;
@override final  int totalPages;

/// Create a copy of GamePage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GamePageCopyWith<_GamePage> get copyWith => __$GamePageCopyWithImpl<_GamePage>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GamePageToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GamePage&&const DeepCollectionEquality().equals(other._items, _items)&&(identical(other.total, total) || other.total == total)&&(identical(other.page, page) || other.page == page)&&(identical(other.totalPages, totalPages) || other.totalPages == totalPages));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),total,page,totalPages);

@override
String toString() {
  return 'GamePage(items: $items, total: $total, page: $page, totalPages: $totalPages)';
}


}

/// @nodoc
abstract mixin class _$GamePageCopyWith<$Res> implements $GamePageCopyWith<$Res> {
  factory _$GamePageCopyWith(_GamePage value, $Res Function(_GamePage) _then) = __$GamePageCopyWithImpl;
@override @useResult
$Res call({
 List<GameListItem> items, int total, int page, int totalPages
});




}
/// @nodoc
class __$GamePageCopyWithImpl<$Res>
    implements _$GamePageCopyWith<$Res> {
  __$GamePageCopyWithImpl(this._self, this._then);

  final _GamePage _self;
  final $Res Function(_GamePage) _then;

/// Create a copy of GamePage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? total = null,Object? page = null,Object? totalPages = null,}) {
  return _then(_GamePage(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<GameListItem>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,totalPages: null == totalPages ? _self.totalPages : totalPages // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
