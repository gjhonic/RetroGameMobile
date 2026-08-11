// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'take_page.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TakePage {

 List<Take> get items; int get total; int get page; int get totalPages;
/// Create a copy of TakePage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TakePageCopyWith<TakePage> get copyWith => _$TakePageCopyWithImpl<TakePage>(this as TakePage, _$identity);

  /// Serializes this TakePage to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TakePage&&const DeepCollectionEquality().equals(other.items, items)&&(identical(other.total, total) || other.total == total)&&(identical(other.page, page) || other.page == page)&&(identical(other.totalPages, totalPages) || other.totalPages == totalPages));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(items),total,page,totalPages);

@override
String toString() {
  return 'TakePage(items: $items, total: $total, page: $page, totalPages: $totalPages)';
}


}

/// @nodoc
abstract mixin class $TakePageCopyWith<$Res>  {
  factory $TakePageCopyWith(TakePage value, $Res Function(TakePage) _then) = _$TakePageCopyWithImpl;
@useResult
$Res call({
 List<Take> items, int total, int page, int totalPages
});




}
/// @nodoc
class _$TakePageCopyWithImpl<$Res>
    implements $TakePageCopyWith<$Res> {
  _$TakePageCopyWithImpl(this._self, this._then);

  final TakePage _self;
  final $Res Function(TakePage) _then;

/// Create a copy of TakePage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? total = null,Object? page = null,Object? totalPages = null,}) {
  return _then(_self.copyWith(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<Take>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,totalPages: null == totalPages ? _self.totalPages : totalPages // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [TakePage].
extension TakePagePatterns on TakePage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TakePage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TakePage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TakePage value)  $default,){
final _that = this;
switch (_that) {
case _TakePage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TakePage value)?  $default,){
final _that = this;
switch (_that) {
case _TakePage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Take> items,  int total,  int page,  int totalPages)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TakePage() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Take> items,  int total,  int page,  int totalPages)  $default,) {final _that = this;
switch (_that) {
case _TakePage():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Take> items,  int total,  int page,  int totalPages)?  $default,) {final _that = this;
switch (_that) {
case _TakePage() when $default != null:
return $default(_that.items,_that.total,_that.page,_that.totalPages);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TakePage implements TakePage {
  const _TakePage({required final  List<Take> items, required this.total, required this.page, required this.totalPages}): _items = items;
  factory _TakePage.fromJson(Map<String, dynamic> json) => _$TakePageFromJson(json);

 final  List<Take> _items;
@override List<Take> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  int total;
@override final  int page;
@override final  int totalPages;

/// Create a copy of TakePage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TakePageCopyWith<_TakePage> get copyWith => __$TakePageCopyWithImpl<_TakePage>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TakePageToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TakePage&&const DeepCollectionEquality().equals(other._items, _items)&&(identical(other.total, total) || other.total == total)&&(identical(other.page, page) || other.page == page)&&(identical(other.totalPages, totalPages) || other.totalPages == totalPages));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),total,page,totalPages);

@override
String toString() {
  return 'TakePage(items: $items, total: $total, page: $page, totalPages: $totalPages)';
}


}

/// @nodoc
abstract mixin class _$TakePageCopyWith<$Res> implements $TakePageCopyWith<$Res> {
  factory _$TakePageCopyWith(_TakePage value, $Res Function(_TakePage) _then) = __$TakePageCopyWithImpl;
@override @useResult
$Res call({
 List<Take> items, int total, int page, int totalPages
});




}
/// @nodoc
class __$TakePageCopyWithImpl<$Res>
    implements _$TakePageCopyWith<$Res> {
  __$TakePageCopyWithImpl(this._self, this._then);

  final _TakePage _self;
  final $Res Function(_TakePage) _then;

/// Create a copy of TakePage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? total = null,Object? page = null,Object? totalPages = null,}) {
  return _then(_TakePage(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<Take>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,totalPages: null == totalPages ? _self.totalPages : totalPages // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
