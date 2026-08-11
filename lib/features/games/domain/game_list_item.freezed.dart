// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'game_list_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GameListItem {

 int? get id; String get name; String get slug; String? get coverImageUrl; String? get description; int? get metacriticScore; int? get popularity; String? get releaseYear;
/// Create a copy of GameListItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GameListItemCopyWith<GameListItem> get copyWith => _$GameListItemCopyWithImpl<GameListItem>(this as GameListItem, _$identity);

  /// Serializes this GameListItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GameListItem&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.coverImageUrl, coverImageUrl) || other.coverImageUrl == coverImageUrl)&&(identical(other.description, description) || other.description == description)&&(identical(other.metacriticScore, metacriticScore) || other.metacriticScore == metacriticScore)&&(identical(other.popularity, popularity) || other.popularity == popularity)&&(identical(other.releaseYear, releaseYear) || other.releaseYear == releaseYear));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,slug,coverImageUrl,description,metacriticScore,popularity,releaseYear);

@override
String toString() {
  return 'GameListItem(id: $id, name: $name, slug: $slug, coverImageUrl: $coverImageUrl, description: $description, metacriticScore: $metacriticScore, popularity: $popularity, releaseYear: $releaseYear)';
}


}

/// @nodoc
abstract mixin class $GameListItemCopyWith<$Res>  {
  factory $GameListItemCopyWith(GameListItem value, $Res Function(GameListItem) _then) = _$GameListItemCopyWithImpl;
@useResult
$Res call({
 int? id, String name, String slug, String? coverImageUrl, String? description, int? metacriticScore, int? popularity, String? releaseYear
});




}
/// @nodoc
class _$GameListItemCopyWithImpl<$Res>
    implements $GameListItemCopyWith<$Res> {
  _$GameListItemCopyWithImpl(this._self, this._then);

  final GameListItem _self;
  final $Res Function(GameListItem) _then;

/// Create a copy of GameListItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = null,Object? slug = null,Object? coverImageUrl = freezed,Object? description = freezed,Object? metacriticScore = freezed,Object? popularity = freezed,Object? releaseYear = freezed,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,coverImageUrl: freezed == coverImageUrl ? _self.coverImageUrl : coverImageUrl // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,metacriticScore: freezed == metacriticScore ? _self.metacriticScore : metacriticScore // ignore: cast_nullable_to_non_nullable
as int?,popularity: freezed == popularity ? _self.popularity : popularity // ignore: cast_nullable_to_non_nullable
as int?,releaseYear: freezed == releaseYear ? _self.releaseYear : releaseYear // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [GameListItem].
extension GameListItemPatterns on GameListItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GameListItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GameListItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GameListItem value)  $default,){
final _that = this;
switch (_that) {
case _GameListItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GameListItem value)?  $default,){
final _that = this;
switch (_that) {
case _GameListItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? id,  String name,  String slug,  String? coverImageUrl,  String? description,  int? metacriticScore,  int? popularity,  String? releaseYear)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GameListItem() when $default != null:
return $default(_that.id,_that.name,_that.slug,_that.coverImageUrl,_that.description,_that.metacriticScore,_that.popularity,_that.releaseYear);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? id,  String name,  String slug,  String? coverImageUrl,  String? description,  int? metacriticScore,  int? popularity,  String? releaseYear)  $default,) {final _that = this;
switch (_that) {
case _GameListItem():
return $default(_that.id,_that.name,_that.slug,_that.coverImageUrl,_that.description,_that.metacriticScore,_that.popularity,_that.releaseYear);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? id,  String name,  String slug,  String? coverImageUrl,  String? description,  int? metacriticScore,  int? popularity,  String? releaseYear)?  $default,) {final _that = this;
switch (_that) {
case _GameListItem() when $default != null:
return $default(_that.id,_that.name,_that.slug,_that.coverImageUrl,_that.description,_that.metacriticScore,_that.popularity,_that.releaseYear);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GameListItem implements GameListItem {
  const _GameListItem({this.id, required this.name, required this.slug, this.coverImageUrl, this.description, this.metacriticScore, this.popularity, this.releaseYear});
  factory _GameListItem.fromJson(Map<String, dynamic> json) => _$GameListItemFromJson(json);

@override final  int? id;
@override final  String name;
@override final  String slug;
@override final  String? coverImageUrl;
@override final  String? description;
@override final  int? metacriticScore;
@override final  int? popularity;
@override final  String? releaseYear;

/// Create a copy of GameListItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GameListItemCopyWith<_GameListItem> get copyWith => __$GameListItemCopyWithImpl<_GameListItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GameListItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GameListItem&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.coverImageUrl, coverImageUrl) || other.coverImageUrl == coverImageUrl)&&(identical(other.description, description) || other.description == description)&&(identical(other.metacriticScore, metacriticScore) || other.metacriticScore == metacriticScore)&&(identical(other.popularity, popularity) || other.popularity == popularity)&&(identical(other.releaseYear, releaseYear) || other.releaseYear == releaseYear));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,slug,coverImageUrl,description,metacriticScore,popularity,releaseYear);

@override
String toString() {
  return 'GameListItem(id: $id, name: $name, slug: $slug, coverImageUrl: $coverImageUrl, description: $description, metacriticScore: $metacriticScore, popularity: $popularity, releaseYear: $releaseYear)';
}


}

/// @nodoc
abstract mixin class _$GameListItemCopyWith<$Res> implements $GameListItemCopyWith<$Res> {
  factory _$GameListItemCopyWith(_GameListItem value, $Res Function(_GameListItem) _then) = __$GameListItemCopyWithImpl;
@override @useResult
$Res call({
 int? id, String name, String slug, String? coverImageUrl, String? description, int? metacriticScore, int? popularity, String? releaseYear
});




}
/// @nodoc
class __$GameListItemCopyWithImpl<$Res>
    implements _$GameListItemCopyWith<$Res> {
  __$GameListItemCopyWithImpl(this._self, this._then);

  final _GameListItem _self;
  final $Res Function(_GameListItem) _then;

/// Create a copy of GameListItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = null,Object? slug = null,Object? coverImageUrl = freezed,Object? description = freezed,Object? metacriticScore = freezed,Object? popularity = freezed,Object? releaseYear = freezed,}) {
  return _then(_GameListItem(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,coverImageUrl: freezed == coverImageUrl ? _self.coverImageUrl : coverImageUrl // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,metacriticScore: freezed == metacriticScore ? _self.metacriticScore : metacriticScore // ignore: cast_nullable_to_non_nullable
as int?,popularity: freezed == popularity ? _self.popularity : popularity // ignore: cast_nullable_to_non_nullable
as int?,releaseYear: freezed == releaseYear ? _self.releaseYear : releaseYear // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
