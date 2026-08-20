// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'take_author.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TakeAuthor {

 int? get id; String? get nickname;
/// Create a copy of TakeAuthor
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TakeAuthorCopyWith<TakeAuthor> get copyWith => _$TakeAuthorCopyWithImpl<TakeAuthor>(this as TakeAuthor, _$identity);

  /// Serializes this TakeAuthor to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TakeAuthor&&(identical(other.id, id) || other.id == id)&&(identical(other.nickname, nickname) || other.nickname == nickname));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,nickname);

@override
String toString() {
  return 'TakeAuthor(id: $id, nickname: $nickname)';
}


}

/// @nodoc
abstract mixin class $TakeAuthorCopyWith<$Res>  {
  factory $TakeAuthorCopyWith(TakeAuthor value, $Res Function(TakeAuthor) _then) = _$TakeAuthorCopyWithImpl;
@useResult
$Res call({
 int? id, String? nickname
});




}
/// @nodoc
class _$TakeAuthorCopyWithImpl<$Res>
    implements $TakeAuthorCopyWith<$Res> {
  _$TakeAuthorCopyWithImpl(this._self, this._then);

  final TakeAuthor _self;
  final $Res Function(TakeAuthor) _then;

/// Create a copy of TakeAuthor
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? nickname = freezed,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,nickname: freezed == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TakeAuthor].
extension TakeAuthorPatterns on TakeAuthor {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TakeAuthor value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TakeAuthor() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TakeAuthor value)  $default,){
final _that = this;
switch (_that) {
case _TakeAuthor():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TakeAuthor value)?  $default,){
final _that = this;
switch (_that) {
case _TakeAuthor() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? id,  String? nickname)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TakeAuthor() when $default != null:
return $default(_that.id,_that.nickname);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? id,  String? nickname)  $default,) {final _that = this;
switch (_that) {
case _TakeAuthor():
return $default(_that.id,_that.nickname);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? id,  String? nickname)?  $default,) {final _that = this;
switch (_that) {
case _TakeAuthor() when $default != null:
return $default(_that.id,_that.nickname);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TakeAuthor implements TakeAuthor {
  const _TakeAuthor({this.id, this.nickname});
  factory _TakeAuthor.fromJson(Map<String, dynamic> json) => _$TakeAuthorFromJson(json);

@override final  int? id;
@override final  String? nickname;

/// Create a copy of TakeAuthor
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TakeAuthorCopyWith<_TakeAuthor> get copyWith => __$TakeAuthorCopyWithImpl<_TakeAuthor>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TakeAuthorToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TakeAuthor&&(identical(other.id, id) || other.id == id)&&(identical(other.nickname, nickname) || other.nickname == nickname));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,nickname);

@override
String toString() {
  return 'TakeAuthor(id: $id, nickname: $nickname)';
}


}

/// @nodoc
abstract mixin class _$TakeAuthorCopyWith<$Res> implements $TakeAuthorCopyWith<$Res> {
  factory _$TakeAuthorCopyWith(_TakeAuthor value, $Res Function(_TakeAuthor) _then) = __$TakeAuthorCopyWithImpl;
@override @useResult
$Res call({
 int? id, String? nickname
});




}
/// @nodoc
class __$TakeAuthorCopyWithImpl<$Res>
    implements _$TakeAuthorCopyWith<$Res> {
  __$TakeAuthorCopyWithImpl(this._self, this._then);

  final _TakeAuthor _self;
  final $Res Function(_TakeAuthor) _then;

/// Create a copy of TakeAuthor
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? nickname = freezed,}) {
  return _then(_TakeAuthor(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,nickname: freezed == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
