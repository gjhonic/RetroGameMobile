// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'take_game_ref.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TakeGameRef {

 int? get id; String get name; String get slug;
/// Create a copy of TakeGameRef
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TakeGameRefCopyWith<TakeGameRef> get copyWith => _$TakeGameRefCopyWithImpl<TakeGameRef>(this as TakeGameRef, _$identity);

  /// Serializes this TakeGameRef to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TakeGameRef&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.slug, slug) || other.slug == slug));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,slug);

@override
String toString() {
  return 'TakeGameRef(id: $id, name: $name, slug: $slug)';
}


}

/// @nodoc
abstract mixin class $TakeGameRefCopyWith<$Res>  {
  factory $TakeGameRefCopyWith(TakeGameRef value, $Res Function(TakeGameRef) _then) = _$TakeGameRefCopyWithImpl;
@useResult
$Res call({
 int? id, String name, String slug
});




}
/// @nodoc
class _$TakeGameRefCopyWithImpl<$Res>
    implements $TakeGameRefCopyWith<$Res> {
  _$TakeGameRefCopyWithImpl(this._self, this._then);

  final TakeGameRef _self;
  final $Res Function(TakeGameRef) _then;

/// Create a copy of TakeGameRef
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = null,Object? slug = null,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [TakeGameRef].
extension TakeGameRefPatterns on TakeGameRef {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TakeGameRef value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TakeGameRef() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TakeGameRef value)  $default,){
final _that = this;
switch (_that) {
case _TakeGameRef():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TakeGameRef value)?  $default,){
final _that = this;
switch (_that) {
case _TakeGameRef() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? id,  String name,  String slug)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TakeGameRef() when $default != null:
return $default(_that.id,_that.name,_that.slug);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? id,  String name,  String slug)  $default,) {final _that = this;
switch (_that) {
case _TakeGameRef():
return $default(_that.id,_that.name,_that.slug);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? id,  String name,  String slug)?  $default,) {final _that = this;
switch (_that) {
case _TakeGameRef() when $default != null:
return $default(_that.id,_that.name,_that.slug);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TakeGameRef implements TakeGameRef {
  const _TakeGameRef({this.id, required this.name, required this.slug});
  factory _TakeGameRef.fromJson(Map<String, dynamic> json) => _$TakeGameRefFromJson(json);

@override final  int? id;
@override final  String name;
@override final  String slug;

/// Create a copy of TakeGameRef
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TakeGameRefCopyWith<_TakeGameRef> get copyWith => __$TakeGameRefCopyWithImpl<_TakeGameRef>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TakeGameRefToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TakeGameRef&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.slug, slug) || other.slug == slug));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,slug);

@override
String toString() {
  return 'TakeGameRef(id: $id, name: $name, slug: $slug)';
}


}

/// @nodoc
abstract mixin class _$TakeGameRefCopyWith<$Res> implements $TakeGameRefCopyWith<$Res> {
  factory _$TakeGameRefCopyWith(_TakeGameRef value, $Res Function(_TakeGameRef) _then) = __$TakeGameRefCopyWithImpl;
@override @useResult
$Res call({
 int? id, String name, String slug
});




}
/// @nodoc
class __$TakeGameRefCopyWithImpl<$Res>
    implements _$TakeGameRefCopyWith<$Res> {
  __$TakeGameRefCopyWithImpl(this._self, this._then);

  final _TakeGameRef _self;
  final $Res Function(_TakeGameRef) _then;

/// Create a copy of TakeGameRef
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = null,Object? slug = null,}) {
  return _then(_TakeGameRef(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
