// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'our_game_post.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OurGamePost {

 int get id; String get title; String get shortDescription; String? get type; String? get imageUrl; String get postedAt; OurGamePostAuthor? get author;
/// Create a copy of OurGamePost
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OurGamePostCopyWith<OurGamePost> get copyWith => _$OurGamePostCopyWithImpl<OurGamePost>(this as OurGamePost, _$identity);

  /// Serializes this OurGamePost to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OurGamePost&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.shortDescription, shortDescription) || other.shortDescription == shortDescription)&&(identical(other.type, type) || other.type == type)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.postedAt, postedAt) || other.postedAt == postedAt)&&(identical(other.author, author) || other.author == author));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,shortDescription,type,imageUrl,postedAt,author);

@override
String toString() {
  return 'OurGamePost(id: $id, title: $title, shortDescription: $shortDescription, type: $type, imageUrl: $imageUrl, postedAt: $postedAt, author: $author)';
}


}

/// @nodoc
abstract mixin class $OurGamePostCopyWith<$Res>  {
  factory $OurGamePostCopyWith(OurGamePost value, $Res Function(OurGamePost) _then) = _$OurGamePostCopyWithImpl;
@useResult
$Res call({
 int id, String title, String shortDescription, String? type, String? imageUrl, String postedAt, OurGamePostAuthor? author
});


$OurGamePostAuthorCopyWith<$Res>? get author;

}
/// @nodoc
class _$OurGamePostCopyWithImpl<$Res>
    implements $OurGamePostCopyWith<$Res> {
  _$OurGamePostCopyWithImpl(this._self, this._then);

  final OurGamePost _self;
  final $Res Function(OurGamePost) _then;

/// Create a copy of OurGamePost
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? shortDescription = null,Object? type = freezed,Object? imageUrl = freezed,Object? postedAt = null,Object? author = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,shortDescription: null == shortDescription ? _self.shortDescription : shortDescription // ignore: cast_nullable_to_non_nullable
as String,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,postedAt: null == postedAt ? _self.postedAt : postedAt // ignore: cast_nullable_to_non_nullable
as String,author: freezed == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as OurGamePostAuthor?,
  ));
}
/// Create a copy of OurGamePost
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OurGamePostAuthorCopyWith<$Res>? get author {
    if (_self.author == null) {
    return null;
  }

  return $OurGamePostAuthorCopyWith<$Res>(_self.author!, (value) {
    return _then(_self.copyWith(author: value));
  });
}
}


/// Adds pattern-matching-related methods to [OurGamePost].
extension OurGamePostPatterns on OurGamePost {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OurGamePost value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OurGamePost() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OurGamePost value)  $default,){
final _that = this;
switch (_that) {
case _OurGamePost():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OurGamePost value)?  $default,){
final _that = this;
switch (_that) {
case _OurGamePost() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String title,  String shortDescription,  String? type,  String? imageUrl,  String postedAt,  OurGamePostAuthor? author)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OurGamePost() when $default != null:
return $default(_that.id,_that.title,_that.shortDescription,_that.type,_that.imageUrl,_that.postedAt,_that.author);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String title,  String shortDescription,  String? type,  String? imageUrl,  String postedAt,  OurGamePostAuthor? author)  $default,) {final _that = this;
switch (_that) {
case _OurGamePost():
return $default(_that.id,_that.title,_that.shortDescription,_that.type,_that.imageUrl,_that.postedAt,_that.author);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String title,  String shortDescription,  String? type,  String? imageUrl,  String postedAt,  OurGamePostAuthor? author)?  $default,) {final _that = this;
switch (_that) {
case _OurGamePost() when $default != null:
return $default(_that.id,_that.title,_that.shortDescription,_that.type,_that.imageUrl,_that.postedAt,_that.author);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OurGamePost implements OurGamePost {
  const _OurGamePost({required this.id, required this.title, required this.shortDescription, this.type, this.imageUrl, required this.postedAt, this.author});
  factory _OurGamePost.fromJson(Map<String, dynamic> json) => _$OurGamePostFromJson(json);

@override final  int id;
@override final  String title;
@override final  String shortDescription;
@override final  String? type;
@override final  String? imageUrl;
@override final  String postedAt;
@override final  OurGamePostAuthor? author;

/// Create a copy of OurGamePost
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OurGamePostCopyWith<_OurGamePost> get copyWith => __$OurGamePostCopyWithImpl<_OurGamePost>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OurGamePostToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OurGamePost&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.shortDescription, shortDescription) || other.shortDescription == shortDescription)&&(identical(other.type, type) || other.type == type)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.postedAt, postedAt) || other.postedAt == postedAt)&&(identical(other.author, author) || other.author == author));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,shortDescription,type,imageUrl,postedAt,author);

@override
String toString() {
  return 'OurGamePost(id: $id, title: $title, shortDescription: $shortDescription, type: $type, imageUrl: $imageUrl, postedAt: $postedAt, author: $author)';
}


}

/// @nodoc
abstract mixin class _$OurGamePostCopyWith<$Res> implements $OurGamePostCopyWith<$Res> {
  factory _$OurGamePostCopyWith(_OurGamePost value, $Res Function(_OurGamePost) _then) = __$OurGamePostCopyWithImpl;
@override @useResult
$Res call({
 int id, String title, String shortDescription, String? type, String? imageUrl, String postedAt, OurGamePostAuthor? author
});


@override $OurGamePostAuthorCopyWith<$Res>? get author;

}
/// @nodoc
class __$OurGamePostCopyWithImpl<$Res>
    implements _$OurGamePostCopyWith<$Res> {
  __$OurGamePostCopyWithImpl(this._self, this._then);

  final _OurGamePost _self;
  final $Res Function(_OurGamePost) _then;

/// Create a copy of OurGamePost
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? shortDescription = null,Object? type = freezed,Object? imageUrl = freezed,Object? postedAt = null,Object? author = freezed,}) {
  return _then(_OurGamePost(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,shortDescription: null == shortDescription ? _self.shortDescription : shortDescription // ignore: cast_nullable_to_non_nullable
as String,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,postedAt: null == postedAt ? _self.postedAt : postedAt // ignore: cast_nullable_to_non_nullable
as String,author: freezed == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as OurGamePostAuthor?,
  ));
}

/// Create a copy of OurGamePost
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OurGamePostAuthorCopyWith<$Res>? get author {
    if (_self.author == null) {
    return null;
  }

  return $OurGamePostAuthorCopyWith<$Res>(_self.author!, (value) {
    return _then(_self.copyWith(author: value));
  });
}
}

// dart format on
