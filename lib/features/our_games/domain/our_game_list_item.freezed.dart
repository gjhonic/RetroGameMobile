// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'our_game_list_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OurGameListItem {

 int get id; String get name; String get slug; String? get status; String? get coverImageUrl; String? get currentVersion; String? get releaseDate; List<String> get genres;
/// Create a copy of OurGameListItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OurGameListItemCopyWith<OurGameListItem> get copyWith => _$OurGameListItemCopyWithImpl<OurGameListItem>(this as OurGameListItem, _$identity);

  /// Serializes this OurGameListItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OurGameListItem&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.status, status) || other.status == status)&&(identical(other.coverImageUrl, coverImageUrl) || other.coverImageUrl == coverImageUrl)&&(identical(other.currentVersion, currentVersion) || other.currentVersion == currentVersion)&&(identical(other.releaseDate, releaseDate) || other.releaseDate == releaseDate)&&const DeepCollectionEquality().equals(other.genres, genres));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,slug,status,coverImageUrl,currentVersion,releaseDate,const DeepCollectionEquality().hash(genres));

@override
String toString() {
  return 'OurGameListItem(id: $id, name: $name, slug: $slug, status: $status, coverImageUrl: $coverImageUrl, currentVersion: $currentVersion, releaseDate: $releaseDate, genres: $genres)';
}


}

/// @nodoc
abstract mixin class $OurGameListItemCopyWith<$Res>  {
  factory $OurGameListItemCopyWith(OurGameListItem value, $Res Function(OurGameListItem) _then) = _$OurGameListItemCopyWithImpl;
@useResult
$Res call({
 int id, String name, String slug, String? status, String? coverImageUrl, String? currentVersion, String? releaseDate, List<String> genres
});




}
/// @nodoc
class _$OurGameListItemCopyWithImpl<$Res>
    implements $OurGameListItemCopyWith<$Res> {
  _$OurGameListItemCopyWithImpl(this._self, this._then);

  final OurGameListItem _self;
  final $Res Function(OurGameListItem) _then;

/// Create a copy of OurGameListItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? slug = null,Object? status = freezed,Object? coverImageUrl = freezed,Object? currentVersion = freezed,Object? releaseDate = freezed,Object? genres = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,coverImageUrl: freezed == coverImageUrl ? _self.coverImageUrl : coverImageUrl // ignore: cast_nullable_to_non_nullable
as String?,currentVersion: freezed == currentVersion ? _self.currentVersion : currentVersion // ignore: cast_nullable_to_non_nullable
as String?,releaseDate: freezed == releaseDate ? _self.releaseDate : releaseDate // ignore: cast_nullable_to_non_nullable
as String?,genres: null == genres ? _self.genres : genres // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [OurGameListItem].
extension OurGameListItemPatterns on OurGameListItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OurGameListItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OurGameListItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OurGameListItem value)  $default,){
final _that = this;
switch (_that) {
case _OurGameListItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OurGameListItem value)?  $default,){
final _that = this;
switch (_that) {
case _OurGameListItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  String slug,  String? status,  String? coverImageUrl,  String? currentVersion,  String? releaseDate,  List<String> genres)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OurGameListItem() when $default != null:
return $default(_that.id,_that.name,_that.slug,_that.status,_that.coverImageUrl,_that.currentVersion,_that.releaseDate,_that.genres);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  String slug,  String? status,  String? coverImageUrl,  String? currentVersion,  String? releaseDate,  List<String> genres)  $default,) {final _that = this;
switch (_that) {
case _OurGameListItem():
return $default(_that.id,_that.name,_that.slug,_that.status,_that.coverImageUrl,_that.currentVersion,_that.releaseDate,_that.genres);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  String slug,  String? status,  String? coverImageUrl,  String? currentVersion,  String? releaseDate,  List<String> genres)?  $default,) {final _that = this;
switch (_that) {
case _OurGameListItem() when $default != null:
return $default(_that.id,_that.name,_that.slug,_that.status,_that.coverImageUrl,_that.currentVersion,_that.releaseDate,_that.genres);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OurGameListItem implements OurGameListItem {
  const _OurGameListItem({required this.id, required this.name, required this.slug, this.status, this.coverImageUrl, this.currentVersion, this.releaseDate, final  List<String> genres = const []}): _genres = genres;
  factory _OurGameListItem.fromJson(Map<String, dynamic> json) => _$OurGameListItemFromJson(json);

@override final  int id;
@override final  String name;
@override final  String slug;
@override final  String? status;
@override final  String? coverImageUrl;
@override final  String? currentVersion;
@override final  String? releaseDate;
 final  List<String> _genres;
@override@JsonKey() List<String> get genres {
  if (_genres is EqualUnmodifiableListView) return _genres;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_genres);
}


/// Create a copy of OurGameListItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OurGameListItemCopyWith<_OurGameListItem> get copyWith => __$OurGameListItemCopyWithImpl<_OurGameListItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OurGameListItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OurGameListItem&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.status, status) || other.status == status)&&(identical(other.coverImageUrl, coverImageUrl) || other.coverImageUrl == coverImageUrl)&&(identical(other.currentVersion, currentVersion) || other.currentVersion == currentVersion)&&(identical(other.releaseDate, releaseDate) || other.releaseDate == releaseDate)&&const DeepCollectionEquality().equals(other._genres, _genres));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,slug,status,coverImageUrl,currentVersion,releaseDate,const DeepCollectionEquality().hash(_genres));

@override
String toString() {
  return 'OurGameListItem(id: $id, name: $name, slug: $slug, status: $status, coverImageUrl: $coverImageUrl, currentVersion: $currentVersion, releaseDate: $releaseDate, genres: $genres)';
}


}

/// @nodoc
abstract mixin class _$OurGameListItemCopyWith<$Res> implements $OurGameListItemCopyWith<$Res> {
  factory _$OurGameListItemCopyWith(_OurGameListItem value, $Res Function(_OurGameListItem) _then) = __$OurGameListItemCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, String slug, String? status, String? coverImageUrl, String? currentVersion, String? releaseDate, List<String> genres
});




}
/// @nodoc
class __$OurGameListItemCopyWithImpl<$Res>
    implements _$OurGameListItemCopyWith<$Res> {
  __$OurGameListItemCopyWithImpl(this._self, this._then);

  final _OurGameListItem _self;
  final $Res Function(_OurGameListItem) _then;

/// Create a copy of OurGameListItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? slug = null,Object? status = freezed,Object? coverImageUrl = freezed,Object? currentVersion = freezed,Object? releaseDate = freezed,Object? genres = null,}) {
  return _then(_OurGameListItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,coverImageUrl: freezed == coverImageUrl ? _self.coverImageUrl : coverImageUrl // ignore: cast_nullable_to_non_nullable
as String?,currentVersion: freezed == currentVersion ? _self.currentVersion : currentVersion // ignore: cast_nullable_to_non_nullable
as String?,releaseDate: freezed == releaseDate ? _self.releaseDate : releaseDate // ignore: cast_nullable_to_non_nullable
as String?,genres: null == genres ? _self._genres : genres // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
