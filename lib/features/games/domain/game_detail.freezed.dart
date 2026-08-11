// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'game_detail.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GameDetail {

 int? get id; String get name; String get slug; String? get coverImageUrl; List<String> get screenshotUrls; String? get description; double? get rating; int? get metacriticScore; int? get popularity; String? get releaseDate; List<String> get developers; List<String> get publishers; List<String> get genres; List<String> get platforms;
/// Create a copy of GameDetail
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GameDetailCopyWith<GameDetail> get copyWith => _$GameDetailCopyWithImpl<GameDetail>(this as GameDetail, _$identity);

  /// Serializes this GameDetail to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GameDetail&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.coverImageUrl, coverImageUrl) || other.coverImageUrl == coverImageUrl)&&const DeepCollectionEquality().equals(other.screenshotUrls, screenshotUrls)&&(identical(other.description, description) || other.description == description)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.metacriticScore, metacriticScore) || other.metacriticScore == metacriticScore)&&(identical(other.popularity, popularity) || other.popularity == popularity)&&(identical(other.releaseDate, releaseDate) || other.releaseDate == releaseDate)&&const DeepCollectionEquality().equals(other.developers, developers)&&const DeepCollectionEquality().equals(other.publishers, publishers)&&const DeepCollectionEquality().equals(other.genres, genres)&&const DeepCollectionEquality().equals(other.platforms, platforms));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,slug,coverImageUrl,const DeepCollectionEquality().hash(screenshotUrls),description,rating,metacriticScore,popularity,releaseDate,const DeepCollectionEquality().hash(developers),const DeepCollectionEquality().hash(publishers),const DeepCollectionEquality().hash(genres),const DeepCollectionEquality().hash(platforms));

@override
String toString() {
  return 'GameDetail(id: $id, name: $name, slug: $slug, coverImageUrl: $coverImageUrl, screenshotUrls: $screenshotUrls, description: $description, rating: $rating, metacriticScore: $metacriticScore, popularity: $popularity, releaseDate: $releaseDate, developers: $developers, publishers: $publishers, genres: $genres, platforms: $platforms)';
}


}

/// @nodoc
abstract mixin class $GameDetailCopyWith<$Res>  {
  factory $GameDetailCopyWith(GameDetail value, $Res Function(GameDetail) _then) = _$GameDetailCopyWithImpl;
@useResult
$Res call({
 int? id, String name, String slug, String? coverImageUrl, List<String> screenshotUrls, String? description, double? rating, int? metacriticScore, int? popularity, String? releaseDate, List<String> developers, List<String> publishers, List<String> genres, List<String> platforms
});




}
/// @nodoc
class _$GameDetailCopyWithImpl<$Res>
    implements $GameDetailCopyWith<$Res> {
  _$GameDetailCopyWithImpl(this._self, this._then);

  final GameDetail _self;
  final $Res Function(GameDetail) _then;

/// Create a copy of GameDetail
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = null,Object? slug = null,Object? coverImageUrl = freezed,Object? screenshotUrls = null,Object? description = freezed,Object? rating = freezed,Object? metacriticScore = freezed,Object? popularity = freezed,Object? releaseDate = freezed,Object? developers = null,Object? publishers = null,Object? genres = null,Object? platforms = null,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,coverImageUrl: freezed == coverImageUrl ? _self.coverImageUrl : coverImageUrl // ignore: cast_nullable_to_non_nullable
as String?,screenshotUrls: null == screenshotUrls ? _self.screenshotUrls : screenshotUrls // ignore: cast_nullable_to_non_nullable
as List<String>,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,rating: freezed == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as double?,metacriticScore: freezed == metacriticScore ? _self.metacriticScore : metacriticScore // ignore: cast_nullable_to_non_nullable
as int?,popularity: freezed == popularity ? _self.popularity : popularity // ignore: cast_nullable_to_non_nullable
as int?,releaseDate: freezed == releaseDate ? _self.releaseDate : releaseDate // ignore: cast_nullable_to_non_nullable
as String?,developers: null == developers ? _self.developers : developers // ignore: cast_nullable_to_non_nullable
as List<String>,publishers: null == publishers ? _self.publishers : publishers // ignore: cast_nullable_to_non_nullable
as List<String>,genres: null == genres ? _self.genres : genres // ignore: cast_nullable_to_non_nullable
as List<String>,platforms: null == platforms ? _self.platforms : platforms // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [GameDetail].
extension GameDetailPatterns on GameDetail {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GameDetail value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GameDetail() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GameDetail value)  $default,){
final _that = this;
switch (_that) {
case _GameDetail():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GameDetail value)?  $default,){
final _that = this;
switch (_that) {
case _GameDetail() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? id,  String name,  String slug,  String? coverImageUrl,  List<String> screenshotUrls,  String? description,  double? rating,  int? metacriticScore,  int? popularity,  String? releaseDate,  List<String> developers,  List<String> publishers,  List<String> genres,  List<String> platforms)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GameDetail() when $default != null:
return $default(_that.id,_that.name,_that.slug,_that.coverImageUrl,_that.screenshotUrls,_that.description,_that.rating,_that.metacriticScore,_that.popularity,_that.releaseDate,_that.developers,_that.publishers,_that.genres,_that.platforms);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? id,  String name,  String slug,  String? coverImageUrl,  List<String> screenshotUrls,  String? description,  double? rating,  int? metacriticScore,  int? popularity,  String? releaseDate,  List<String> developers,  List<String> publishers,  List<String> genres,  List<String> platforms)  $default,) {final _that = this;
switch (_that) {
case _GameDetail():
return $default(_that.id,_that.name,_that.slug,_that.coverImageUrl,_that.screenshotUrls,_that.description,_that.rating,_that.metacriticScore,_that.popularity,_that.releaseDate,_that.developers,_that.publishers,_that.genres,_that.platforms);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? id,  String name,  String slug,  String? coverImageUrl,  List<String> screenshotUrls,  String? description,  double? rating,  int? metacriticScore,  int? popularity,  String? releaseDate,  List<String> developers,  List<String> publishers,  List<String> genres,  List<String> platforms)?  $default,) {final _that = this;
switch (_that) {
case _GameDetail() when $default != null:
return $default(_that.id,_that.name,_that.slug,_that.coverImageUrl,_that.screenshotUrls,_that.description,_that.rating,_that.metacriticScore,_that.popularity,_that.releaseDate,_that.developers,_that.publishers,_that.genres,_that.platforms);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GameDetail implements GameDetail {
  const _GameDetail({this.id, required this.name, required this.slug, this.coverImageUrl, final  List<String> screenshotUrls = const [], this.description, this.rating, this.metacriticScore, this.popularity, this.releaseDate, final  List<String> developers = const [], final  List<String> publishers = const [], final  List<String> genres = const [], final  List<String> platforms = const []}): _screenshotUrls = screenshotUrls,_developers = developers,_publishers = publishers,_genres = genres,_platforms = platforms;
  factory _GameDetail.fromJson(Map<String, dynamic> json) => _$GameDetailFromJson(json);

@override final  int? id;
@override final  String name;
@override final  String slug;
@override final  String? coverImageUrl;
 final  List<String> _screenshotUrls;
@override@JsonKey() List<String> get screenshotUrls {
  if (_screenshotUrls is EqualUnmodifiableListView) return _screenshotUrls;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_screenshotUrls);
}

@override final  String? description;
@override final  double? rating;
@override final  int? metacriticScore;
@override final  int? popularity;
@override final  String? releaseDate;
 final  List<String> _developers;
@override@JsonKey() List<String> get developers {
  if (_developers is EqualUnmodifiableListView) return _developers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_developers);
}

 final  List<String> _publishers;
@override@JsonKey() List<String> get publishers {
  if (_publishers is EqualUnmodifiableListView) return _publishers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_publishers);
}

 final  List<String> _genres;
@override@JsonKey() List<String> get genres {
  if (_genres is EqualUnmodifiableListView) return _genres;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_genres);
}

 final  List<String> _platforms;
@override@JsonKey() List<String> get platforms {
  if (_platforms is EqualUnmodifiableListView) return _platforms;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_platforms);
}


/// Create a copy of GameDetail
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GameDetailCopyWith<_GameDetail> get copyWith => __$GameDetailCopyWithImpl<_GameDetail>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GameDetailToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GameDetail&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.coverImageUrl, coverImageUrl) || other.coverImageUrl == coverImageUrl)&&const DeepCollectionEquality().equals(other._screenshotUrls, _screenshotUrls)&&(identical(other.description, description) || other.description == description)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.metacriticScore, metacriticScore) || other.metacriticScore == metacriticScore)&&(identical(other.popularity, popularity) || other.popularity == popularity)&&(identical(other.releaseDate, releaseDate) || other.releaseDate == releaseDate)&&const DeepCollectionEquality().equals(other._developers, _developers)&&const DeepCollectionEquality().equals(other._publishers, _publishers)&&const DeepCollectionEquality().equals(other._genres, _genres)&&const DeepCollectionEquality().equals(other._platforms, _platforms));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,slug,coverImageUrl,const DeepCollectionEquality().hash(_screenshotUrls),description,rating,metacriticScore,popularity,releaseDate,const DeepCollectionEquality().hash(_developers),const DeepCollectionEquality().hash(_publishers),const DeepCollectionEquality().hash(_genres),const DeepCollectionEquality().hash(_platforms));

@override
String toString() {
  return 'GameDetail(id: $id, name: $name, slug: $slug, coverImageUrl: $coverImageUrl, screenshotUrls: $screenshotUrls, description: $description, rating: $rating, metacriticScore: $metacriticScore, popularity: $popularity, releaseDate: $releaseDate, developers: $developers, publishers: $publishers, genres: $genres, platforms: $platforms)';
}


}

/// @nodoc
abstract mixin class _$GameDetailCopyWith<$Res> implements $GameDetailCopyWith<$Res> {
  factory _$GameDetailCopyWith(_GameDetail value, $Res Function(_GameDetail) _then) = __$GameDetailCopyWithImpl;
@override @useResult
$Res call({
 int? id, String name, String slug, String? coverImageUrl, List<String> screenshotUrls, String? description, double? rating, int? metacriticScore, int? popularity, String? releaseDate, List<String> developers, List<String> publishers, List<String> genres, List<String> platforms
});




}
/// @nodoc
class __$GameDetailCopyWithImpl<$Res>
    implements _$GameDetailCopyWith<$Res> {
  __$GameDetailCopyWithImpl(this._self, this._then);

  final _GameDetail _self;
  final $Res Function(_GameDetail) _then;

/// Create a copy of GameDetail
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = null,Object? slug = null,Object? coverImageUrl = freezed,Object? screenshotUrls = null,Object? description = freezed,Object? rating = freezed,Object? metacriticScore = freezed,Object? popularity = freezed,Object? releaseDate = freezed,Object? developers = null,Object? publishers = null,Object? genres = null,Object? platforms = null,}) {
  return _then(_GameDetail(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,coverImageUrl: freezed == coverImageUrl ? _self.coverImageUrl : coverImageUrl // ignore: cast_nullable_to_non_nullable
as String?,screenshotUrls: null == screenshotUrls ? _self._screenshotUrls : screenshotUrls // ignore: cast_nullable_to_non_nullable
as List<String>,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,rating: freezed == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as double?,metacriticScore: freezed == metacriticScore ? _self.metacriticScore : metacriticScore // ignore: cast_nullable_to_non_nullable
as int?,popularity: freezed == popularity ? _self.popularity : popularity // ignore: cast_nullable_to_non_nullable
as int?,releaseDate: freezed == releaseDate ? _self.releaseDate : releaseDate // ignore: cast_nullable_to_non_nullable
as String?,developers: null == developers ? _self._developers : developers // ignore: cast_nullable_to_non_nullable
as List<String>,publishers: null == publishers ? _self._publishers : publishers // ignore: cast_nullable_to_non_nullable
as List<String>,genres: null == genres ? _self._genres : genres // ignore: cast_nullable_to_non_nullable
as List<String>,platforms: null == platforms ? _self._platforms : platforms // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
