// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'take.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Take {

 int get id; String get text; String get createdAt; TakeAuthor get author; TakeGameRef get game; int get likeCount; int get dislikeCount; int get commentCount;
/// Create a copy of Take
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TakeCopyWith<Take> get copyWith => _$TakeCopyWithImpl<Take>(this as Take, _$identity);

  /// Serializes this Take to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Take&&(identical(other.id, id) || other.id == id)&&(identical(other.text, text) || other.text == text)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.author, author) || other.author == author)&&(identical(other.game, game) || other.game == game)&&(identical(other.likeCount, likeCount) || other.likeCount == likeCount)&&(identical(other.dislikeCount, dislikeCount) || other.dislikeCount == dislikeCount)&&(identical(other.commentCount, commentCount) || other.commentCount == commentCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,text,createdAt,author,game,likeCount,dislikeCount,commentCount);

@override
String toString() {
  return 'Take(id: $id, text: $text, createdAt: $createdAt, author: $author, game: $game, likeCount: $likeCount, dislikeCount: $dislikeCount, commentCount: $commentCount)';
}


}

/// @nodoc
abstract mixin class $TakeCopyWith<$Res>  {
  factory $TakeCopyWith(Take value, $Res Function(Take) _then) = _$TakeCopyWithImpl;
@useResult
$Res call({
 int id, String text, String createdAt, TakeAuthor author, TakeGameRef game, int likeCount, int dislikeCount, int commentCount
});


$TakeAuthorCopyWith<$Res> get author;$TakeGameRefCopyWith<$Res> get game;

}
/// @nodoc
class _$TakeCopyWithImpl<$Res>
    implements $TakeCopyWith<$Res> {
  _$TakeCopyWithImpl(this._self, this._then);

  final Take _self;
  final $Res Function(Take) _then;

/// Create a copy of Take
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? text = null,Object? createdAt = null,Object? author = null,Object? game = null,Object? likeCount = null,Object? dislikeCount = null,Object? commentCount = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,author: null == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as TakeAuthor,game: null == game ? _self.game : game // ignore: cast_nullable_to_non_nullable
as TakeGameRef,likeCount: null == likeCount ? _self.likeCount : likeCount // ignore: cast_nullable_to_non_nullable
as int,dislikeCount: null == dislikeCount ? _self.dislikeCount : dislikeCount // ignore: cast_nullable_to_non_nullable
as int,commentCount: null == commentCount ? _self.commentCount : commentCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of Take
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TakeAuthorCopyWith<$Res> get author {
  
  return $TakeAuthorCopyWith<$Res>(_self.author, (value) {
    return _then(_self.copyWith(author: value));
  });
}/// Create a copy of Take
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TakeGameRefCopyWith<$Res> get game {
  
  return $TakeGameRefCopyWith<$Res>(_self.game, (value) {
    return _then(_self.copyWith(game: value));
  });
}
}


/// Adds pattern-matching-related methods to [Take].
extension TakePatterns on Take {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Take value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Take() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Take value)  $default,){
final _that = this;
switch (_that) {
case _Take():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Take value)?  $default,){
final _that = this;
switch (_that) {
case _Take() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String text,  String createdAt,  TakeAuthor author,  TakeGameRef game,  int likeCount,  int dislikeCount,  int commentCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Take() when $default != null:
return $default(_that.id,_that.text,_that.createdAt,_that.author,_that.game,_that.likeCount,_that.dislikeCount,_that.commentCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String text,  String createdAt,  TakeAuthor author,  TakeGameRef game,  int likeCount,  int dislikeCount,  int commentCount)  $default,) {final _that = this;
switch (_that) {
case _Take():
return $default(_that.id,_that.text,_that.createdAt,_that.author,_that.game,_that.likeCount,_that.dislikeCount,_that.commentCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String text,  String createdAt,  TakeAuthor author,  TakeGameRef game,  int likeCount,  int dislikeCount,  int commentCount)?  $default,) {final _that = this;
switch (_that) {
case _Take() when $default != null:
return $default(_that.id,_that.text,_that.createdAt,_that.author,_that.game,_that.likeCount,_that.dislikeCount,_that.commentCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Take implements Take {
  const _Take({required this.id, required this.text, required this.createdAt, required this.author, required this.game, required this.likeCount, required this.dislikeCount, required this.commentCount});
  factory _Take.fromJson(Map<String, dynamic> json) => _$TakeFromJson(json);

@override final  int id;
@override final  String text;
@override final  String createdAt;
@override final  TakeAuthor author;
@override final  TakeGameRef game;
@override final  int likeCount;
@override final  int dislikeCount;
@override final  int commentCount;

/// Create a copy of Take
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TakeCopyWith<_Take> get copyWith => __$TakeCopyWithImpl<_Take>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TakeToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Take&&(identical(other.id, id) || other.id == id)&&(identical(other.text, text) || other.text == text)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.author, author) || other.author == author)&&(identical(other.game, game) || other.game == game)&&(identical(other.likeCount, likeCount) || other.likeCount == likeCount)&&(identical(other.dislikeCount, dislikeCount) || other.dislikeCount == dislikeCount)&&(identical(other.commentCount, commentCount) || other.commentCount == commentCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,text,createdAt,author,game,likeCount,dislikeCount,commentCount);

@override
String toString() {
  return 'Take(id: $id, text: $text, createdAt: $createdAt, author: $author, game: $game, likeCount: $likeCount, dislikeCount: $dislikeCount, commentCount: $commentCount)';
}


}

/// @nodoc
abstract mixin class _$TakeCopyWith<$Res> implements $TakeCopyWith<$Res> {
  factory _$TakeCopyWith(_Take value, $Res Function(_Take) _then) = __$TakeCopyWithImpl;
@override @useResult
$Res call({
 int id, String text, String createdAt, TakeAuthor author, TakeGameRef game, int likeCount, int dislikeCount, int commentCount
});


@override $TakeAuthorCopyWith<$Res> get author;@override $TakeGameRefCopyWith<$Res> get game;

}
/// @nodoc
class __$TakeCopyWithImpl<$Res>
    implements _$TakeCopyWith<$Res> {
  __$TakeCopyWithImpl(this._self, this._then);

  final _Take _self;
  final $Res Function(_Take) _then;

/// Create a copy of Take
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? text = null,Object? createdAt = null,Object? author = null,Object? game = null,Object? likeCount = null,Object? dislikeCount = null,Object? commentCount = null,}) {
  return _then(_Take(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,author: null == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as TakeAuthor,game: null == game ? _self.game : game // ignore: cast_nullable_to_non_nullable
as TakeGameRef,likeCount: null == likeCount ? _self.likeCount : likeCount // ignore: cast_nullable_to_non_nullable
as int,dislikeCount: null == dislikeCount ? _self.dislikeCount : dislikeCount // ignore: cast_nullable_to_non_nullable
as int,commentCount: null == commentCount ? _self.commentCount : commentCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of Take
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TakeAuthorCopyWith<$Res> get author {
  
  return $TakeAuthorCopyWith<$Res>(_self.author, (value) {
    return _then(_self.copyWith(author: value));
  });
}/// Create a copy of Take
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TakeGameRefCopyWith<$Res> get game {
  
  return $TakeGameRefCopyWith<$Res>(_self.game, (value) {
    return _then(_self.copyWith(game: value));
  });
}
}

// dart format on
