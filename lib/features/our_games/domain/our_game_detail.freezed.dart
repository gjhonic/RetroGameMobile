// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'our_game_detail.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OurGameDetail {

 int get id; String get name; String get slug; String? get status; String? get coverImageUrl; String? get bannerImageUrl; String? get currentVersion; String? get releaseDate; String? get description; List<String> get genres; List<String> get screenshotUrls;
/// Create a copy of OurGameDetail
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OurGameDetailCopyWith<OurGameDetail> get copyWith => _$OurGameDetailCopyWithImpl<OurGameDetail>(this as OurGameDetail, _$identity);

  /// Serializes this OurGameDetail to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OurGameDetail&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.status, status) || other.status == status)&&(identical(other.coverImageUrl, coverImageUrl) || other.coverImageUrl == coverImageUrl)&&(identical(other.bannerImageUrl, bannerImageUrl) || other.bannerImageUrl == bannerImageUrl)&&(identical(other.currentVersion, currentVersion) || other.currentVersion == currentVersion)&&(identical(other.releaseDate, releaseDate) || other.releaseDate == releaseDate)&&(identical(other.description, description) || other.description == description)&&const DeepCollectionEquality().equals(other.genres, genres)&&const DeepCollectionEquality().equals(other.screenshotUrls, screenshotUrls));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,slug,status,coverImageUrl,bannerImageUrl,currentVersion,releaseDate,description,const DeepCollectionEquality().hash(genres),const DeepCollectionEquality().hash(screenshotUrls));

@override
String toString() {
  return 'OurGameDetail(id: $id, name: $name, slug: $slug, status: $status, coverImageUrl: $coverImageUrl, bannerImageUrl: $bannerImageUrl, currentVersion: $currentVersion, releaseDate: $releaseDate, description: $description, genres: $genres, screenshotUrls: $screenshotUrls)';
}


}

/// @nodoc
abstract mixin class $OurGameDetailCopyWith<$Res>  {
  factory $OurGameDetailCopyWith(OurGameDetail value, $Res Function(OurGameDetail) _then) = _$OurGameDetailCopyWithImpl;
@useResult
$Res call({
 int id, String name, String slug, String? status, String? coverImageUrl, String? bannerImageUrl, String? currentVersion, String? releaseDate, String? description, List<String> genres, List<String> screenshotUrls
});




}
/// @nodoc
class _$OurGameDetailCopyWithImpl<$Res>
    implements $OurGameDetailCopyWith<$Res> {
  _$OurGameDetailCopyWithImpl(this._self, this._then);

  final OurGameDetail _self;
  final $Res Function(OurGameDetail) _then;

/// Create a copy of OurGameDetail
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? slug = null,Object? status = freezed,Object? coverImageUrl = freezed,Object? bannerImageUrl = freezed,Object? currentVersion = freezed,Object? releaseDate = freezed,Object? description = freezed,Object? genres = null,Object? screenshotUrls = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,coverImageUrl: freezed == coverImageUrl ? _self.coverImageUrl : coverImageUrl // ignore: cast_nullable_to_non_nullable
as String?,bannerImageUrl: freezed == bannerImageUrl ? _self.bannerImageUrl : bannerImageUrl // ignore: cast_nullable_to_non_nullable
as String?,currentVersion: freezed == currentVersion ? _self.currentVersion : currentVersion // ignore: cast_nullable_to_non_nullable
as String?,releaseDate: freezed == releaseDate ? _self.releaseDate : releaseDate // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,genres: null == genres ? _self.genres : genres // ignore: cast_nullable_to_non_nullable
as List<String>,screenshotUrls: null == screenshotUrls ? _self.screenshotUrls : screenshotUrls // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [OurGameDetail].
extension OurGameDetailPatterns on OurGameDetail {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OurGameDetail value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OurGameDetail() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OurGameDetail value)  $default,){
final _that = this;
switch (_that) {
case _OurGameDetail():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OurGameDetail value)?  $default,){
final _that = this;
switch (_that) {
case _OurGameDetail() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  String slug,  String? status,  String? coverImageUrl,  String? bannerImageUrl,  String? currentVersion,  String? releaseDate,  String? description,  List<String> genres,  List<String> screenshotUrls)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OurGameDetail() when $default != null:
return $default(_that.id,_that.name,_that.slug,_that.status,_that.coverImageUrl,_that.bannerImageUrl,_that.currentVersion,_that.releaseDate,_that.description,_that.genres,_that.screenshotUrls);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  String slug,  String? status,  String? coverImageUrl,  String? bannerImageUrl,  String? currentVersion,  String? releaseDate,  String? description,  List<String> genres,  List<String> screenshotUrls)  $default,) {final _that = this;
switch (_that) {
case _OurGameDetail():
return $default(_that.id,_that.name,_that.slug,_that.status,_that.coverImageUrl,_that.bannerImageUrl,_that.currentVersion,_that.releaseDate,_that.description,_that.genres,_that.screenshotUrls);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  String slug,  String? status,  String? coverImageUrl,  String? bannerImageUrl,  String? currentVersion,  String? releaseDate,  String? description,  List<String> genres,  List<String> screenshotUrls)?  $default,) {final _that = this;
switch (_that) {
case _OurGameDetail() when $default != null:
return $default(_that.id,_that.name,_that.slug,_that.status,_that.coverImageUrl,_that.bannerImageUrl,_that.currentVersion,_that.releaseDate,_that.description,_that.genres,_that.screenshotUrls);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OurGameDetail implements OurGameDetail {
  const _OurGameDetail({required this.id, required this.name, required this.slug, this.status, this.coverImageUrl, this.bannerImageUrl, this.currentVersion, this.releaseDate, this.description, final  List<String> genres = const [], final  List<String> screenshotUrls = const []}): _genres = genres,_screenshotUrls = screenshotUrls;
  factory _OurGameDetail.fromJson(Map<String, dynamic> json) => _$OurGameDetailFromJson(json);

@override final  int id;
@override final  String name;
@override final  String slug;
@override final  String? status;
@override final  String? coverImageUrl;
@override final  String? bannerImageUrl;
@override final  String? currentVersion;
@override final  String? releaseDate;
@override final  String? description;
 final  List<String> _genres;
@override@JsonKey() List<String> get genres {
  if (_genres is EqualUnmodifiableListView) return _genres;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_genres);
}

 final  List<String> _screenshotUrls;
@override@JsonKey() List<String> get screenshotUrls {
  if (_screenshotUrls is EqualUnmodifiableListView) return _screenshotUrls;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_screenshotUrls);
}


/// Create a copy of OurGameDetail
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OurGameDetailCopyWith<_OurGameDetail> get copyWith => __$OurGameDetailCopyWithImpl<_OurGameDetail>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OurGameDetailToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OurGameDetail&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.status, status) || other.status == status)&&(identical(other.coverImageUrl, coverImageUrl) || other.coverImageUrl == coverImageUrl)&&(identical(other.bannerImageUrl, bannerImageUrl) || other.bannerImageUrl == bannerImageUrl)&&(identical(other.currentVersion, currentVersion) || other.currentVersion == currentVersion)&&(identical(other.releaseDate, releaseDate) || other.releaseDate == releaseDate)&&(identical(other.description, description) || other.description == description)&&const DeepCollectionEquality().equals(other._genres, _genres)&&const DeepCollectionEquality().equals(other._screenshotUrls, _screenshotUrls));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,slug,status,coverImageUrl,bannerImageUrl,currentVersion,releaseDate,description,const DeepCollectionEquality().hash(_genres),const DeepCollectionEquality().hash(_screenshotUrls));

@override
String toString() {
  return 'OurGameDetail(id: $id, name: $name, slug: $slug, status: $status, coverImageUrl: $coverImageUrl, bannerImageUrl: $bannerImageUrl, currentVersion: $currentVersion, releaseDate: $releaseDate, description: $description, genres: $genres, screenshotUrls: $screenshotUrls)';
}


}

/// @nodoc
abstract mixin class _$OurGameDetailCopyWith<$Res> implements $OurGameDetailCopyWith<$Res> {
  factory _$OurGameDetailCopyWith(_OurGameDetail value, $Res Function(_OurGameDetail) _then) = __$OurGameDetailCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, String slug, String? status, String? coverImageUrl, String? bannerImageUrl, String? currentVersion, String? releaseDate, String? description, List<String> genres, List<String> screenshotUrls
});




}
/// @nodoc
class __$OurGameDetailCopyWithImpl<$Res>
    implements _$OurGameDetailCopyWith<$Res> {
  __$OurGameDetailCopyWithImpl(this._self, this._then);

  final _OurGameDetail _self;
  final $Res Function(_OurGameDetail) _then;

/// Create a copy of OurGameDetail
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? slug = null,Object? status = freezed,Object? coverImageUrl = freezed,Object? bannerImageUrl = freezed,Object? currentVersion = freezed,Object? releaseDate = freezed,Object? description = freezed,Object? genres = null,Object? screenshotUrls = null,}) {
  return _then(_OurGameDetail(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,coverImageUrl: freezed == coverImageUrl ? _self.coverImageUrl : coverImageUrl // ignore: cast_nullable_to_non_nullable
as String?,bannerImageUrl: freezed == bannerImageUrl ? _self.bannerImageUrl : bannerImageUrl // ignore: cast_nullable_to_non_nullable
as String?,currentVersion: freezed == currentVersion ? _self.currentVersion : currentVersion // ignore: cast_nullable_to_non_nullable
as String?,releaseDate: freezed == releaseDate ? _self.releaseDate : releaseDate // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,genres: null == genres ? _self._genres : genres // ignore: cast_nullable_to_non_nullable
as List<String>,screenshotUrls: null == screenshotUrls ? _self._screenshotUrls : screenshotUrls // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
