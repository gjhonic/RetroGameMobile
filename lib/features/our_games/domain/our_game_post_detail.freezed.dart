// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'our_game_post_detail.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OurGamePostDetail {

 int get id; String get title; String get shortDescription; String get fullDescription; String? get type; String? get imageUrl; String get postedAt; OurGamePostAuthor? get author;
/// Create a copy of OurGamePostDetail
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OurGamePostDetailCopyWith<OurGamePostDetail> get copyWith => _$OurGamePostDetailCopyWithImpl<OurGamePostDetail>(this as OurGamePostDetail, _$identity);

  /// Serializes this OurGamePostDetail to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OurGamePostDetail&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.shortDescription, shortDescription) || other.shortDescription == shortDescription)&&(identical(other.fullDescription, fullDescription) || other.fullDescription == fullDescription)&&(identical(other.type, type) || other.type == type)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.postedAt, postedAt) || other.postedAt == postedAt)&&(identical(other.author, author) || other.author == author));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,shortDescription,fullDescription,type,imageUrl,postedAt,author);

@override
String toString() {
  return 'OurGamePostDetail(id: $id, title: $title, shortDescription: $shortDescription, fullDescription: $fullDescription, type: $type, imageUrl: $imageUrl, postedAt: $postedAt, author: $author)';
}


}

/// @nodoc
abstract mixin class $OurGamePostDetailCopyWith<$Res>  {
  factory $OurGamePostDetailCopyWith(OurGamePostDetail value, $Res Function(OurGamePostDetail) _then) = _$OurGamePostDetailCopyWithImpl;
@useResult
$Res call({
 int id, String title, String shortDescription, String fullDescription, String? type, String? imageUrl, String postedAt, OurGamePostAuthor? author
});


$OurGamePostAuthorCopyWith<$Res>? get author;

}
/// @nodoc
class _$OurGamePostDetailCopyWithImpl<$Res>
    implements $OurGamePostDetailCopyWith<$Res> {
  _$OurGamePostDetailCopyWithImpl(this._self, this._then);

  final OurGamePostDetail _self;
  final $Res Function(OurGamePostDetail) _then;

/// Create a copy of OurGamePostDetail
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? shortDescription = null,Object? fullDescription = null,Object? type = freezed,Object? imageUrl = freezed,Object? postedAt = null,Object? author = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,shortDescription: null == shortDescription ? _self.shortDescription : shortDescription // ignore: cast_nullable_to_non_nullable
as String,fullDescription: null == fullDescription ? _self.fullDescription : fullDescription // ignore: cast_nullable_to_non_nullable
as String,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,postedAt: null == postedAt ? _self.postedAt : postedAt // ignore: cast_nullable_to_non_nullable
as String,author: freezed == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as OurGamePostAuthor?,
  ));
}
/// Create a copy of OurGamePostDetail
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


/// Adds pattern-matching-related methods to [OurGamePostDetail].
extension OurGamePostDetailPatterns on OurGamePostDetail {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OurGamePostDetail value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OurGamePostDetail() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OurGamePostDetail value)  $default,){
final _that = this;
switch (_that) {
case _OurGamePostDetail():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OurGamePostDetail value)?  $default,){
final _that = this;
switch (_that) {
case _OurGamePostDetail() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String title,  String shortDescription,  String fullDescription,  String? type,  String? imageUrl,  String postedAt,  OurGamePostAuthor? author)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OurGamePostDetail() when $default != null:
return $default(_that.id,_that.title,_that.shortDescription,_that.fullDescription,_that.type,_that.imageUrl,_that.postedAt,_that.author);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String title,  String shortDescription,  String fullDescription,  String? type,  String? imageUrl,  String postedAt,  OurGamePostAuthor? author)  $default,) {final _that = this;
switch (_that) {
case _OurGamePostDetail():
return $default(_that.id,_that.title,_that.shortDescription,_that.fullDescription,_that.type,_that.imageUrl,_that.postedAt,_that.author);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String title,  String shortDescription,  String fullDescription,  String? type,  String? imageUrl,  String postedAt,  OurGamePostAuthor? author)?  $default,) {final _that = this;
switch (_that) {
case _OurGamePostDetail() when $default != null:
return $default(_that.id,_that.title,_that.shortDescription,_that.fullDescription,_that.type,_that.imageUrl,_that.postedAt,_that.author);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OurGamePostDetail implements OurGamePostDetail {
  const _OurGamePostDetail({required this.id, required this.title, required this.shortDescription, required this.fullDescription, this.type, this.imageUrl, required this.postedAt, this.author});
  factory _OurGamePostDetail.fromJson(Map<String, dynamic> json) => _$OurGamePostDetailFromJson(json);

@override final  int id;
@override final  String title;
@override final  String shortDescription;
@override final  String fullDescription;
@override final  String? type;
@override final  String? imageUrl;
@override final  String postedAt;
@override final  OurGamePostAuthor? author;

/// Create a copy of OurGamePostDetail
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OurGamePostDetailCopyWith<_OurGamePostDetail> get copyWith => __$OurGamePostDetailCopyWithImpl<_OurGamePostDetail>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OurGamePostDetailToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OurGamePostDetail&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.shortDescription, shortDescription) || other.shortDescription == shortDescription)&&(identical(other.fullDescription, fullDescription) || other.fullDescription == fullDescription)&&(identical(other.type, type) || other.type == type)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.postedAt, postedAt) || other.postedAt == postedAt)&&(identical(other.author, author) || other.author == author));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,shortDescription,fullDescription,type,imageUrl,postedAt,author);

@override
String toString() {
  return 'OurGamePostDetail(id: $id, title: $title, shortDescription: $shortDescription, fullDescription: $fullDescription, type: $type, imageUrl: $imageUrl, postedAt: $postedAt, author: $author)';
}


}

/// @nodoc
abstract mixin class _$OurGamePostDetailCopyWith<$Res> implements $OurGamePostDetailCopyWith<$Res> {
  factory _$OurGamePostDetailCopyWith(_OurGamePostDetail value, $Res Function(_OurGamePostDetail) _then) = __$OurGamePostDetailCopyWithImpl;
@override @useResult
$Res call({
 int id, String title, String shortDescription, String fullDescription, String? type, String? imageUrl, String postedAt, OurGamePostAuthor? author
});


@override $OurGamePostAuthorCopyWith<$Res>? get author;

}
/// @nodoc
class __$OurGamePostDetailCopyWithImpl<$Res>
    implements _$OurGamePostDetailCopyWith<$Res> {
  __$OurGamePostDetailCopyWithImpl(this._self, this._then);

  final _OurGamePostDetail _self;
  final $Res Function(_OurGamePostDetail) _then;

/// Create a copy of OurGamePostDetail
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? shortDescription = null,Object? fullDescription = null,Object? type = freezed,Object? imageUrl = freezed,Object? postedAt = null,Object? author = freezed,}) {
  return _then(_OurGamePostDetail(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,shortDescription: null == shortDescription ? _self.shortDescription : shortDescription // ignore: cast_nullable_to_non_nullable
as String,fullDescription: null == fullDescription ? _self.fullDescription : fullDescription // ignore: cast_nullable_to_non_nullable
as String,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,postedAt: null == postedAt ? _self.postedAt : postedAt // ignore: cast_nullable_to_non_nullable
as String,author: freezed == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as OurGamePostAuthor?,
  ));
}

/// Create a copy of OurGamePostDetail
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
