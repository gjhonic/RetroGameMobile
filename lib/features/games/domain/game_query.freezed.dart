// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'game_query.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$GameQuery {

 int get page; String? get name; int? get genreId; int? get platformId; int? get releaseYearFrom; int? get releaseYearTo; GameSortField get sortBy; SortDirection get sortDir;
/// Create a copy of GameQuery
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GameQueryCopyWith<GameQuery> get copyWith => _$GameQueryCopyWithImpl<GameQuery>(this as GameQuery, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GameQuery&&(identical(other.page, page) || other.page == page)&&(identical(other.name, name) || other.name == name)&&(identical(other.genreId, genreId) || other.genreId == genreId)&&(identical(other.platformId, platformId) || other.platformId == platformId)&&(identical(other.releaseYearFrom, releaseYearFrom) || other.releaseYearFrom == releaseYearFrom)&&(identical(other.releaseYearTo, releaseYearTo) || other.releaseYearTo == releaseYearTo)&&(identical(other.sortBy, sortBy) || other.sortBy == sortBy)&&(identical(other.sortDir, sortDir) || other.sortDir == sortDir));
}


@override
int get hashCode => Object.hash(runtimeType,page,name,genreId,platformId,releaseYearFrom,releaseYearTo,sortBy,sortDir);

@override
String toString() {
  return 'GameQuery(page: $page, name: $name, genreId: $genreId, platformId: $platformId, releaseYearFrom: $releaseYearFrom, releaseYearTo: $releaseYearTo, sortBy: $sortBy, sortDir: $sortDir)';
}


}

/// @nodoc
abstract mixin class $GameQueryCopyWith<$Res>  {
  factory $GameQueryCopyWith(GameQuery value, $Res Function(GameQuery) _then) = _$GameQueryCopyWithImpl;
@useResult
$Res call({
 int page, String? name, int? genreId, int? platformId, int? releaseYearFrom, int? releaseYearTo, GameSortField sortBy, SortDirection sortDir
});




}
/// @nodoc
class _$GameQueryCopyWithImpl<$Res>
    implements $GameQueryCopyWith<$Res> {
  _$GameQueryCopyWithImpl(this._self, this._then);

  final GameQuery _self;
  final $Res Function(GameQuery) _then;

/// Create a copy of GameQuery
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? page = null,Object? name = freezed,Object? genreId = freezed,Object? platformId = freezed,Object? releaseYearFrom = freezed,Object? releaseYearTo = freezed,Object? sortBy = null,Object? sortDir = null,}) {
  return _then(_self.copyWith(
page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,genreId: freezed == genreId ? _self.genreId : genreId // ignore: cast_nullable_to_non_nullable
as int?,platformId: freezed == platformId ? _self.platformId : platformId // ignore: cast_nullable_to_non_nullable
as int?,releaseYearFrom: freezed == releaseYearFrom ? _self.releaseYearFrom : releaseYearFrom // ignore: cast_nullable_to_non_nullable
as int?,releaseYearTo: freezed == releaseYearTo ? _self.releaseYearTo : releaseYearTo // ignore: cast_nullable_to_non_nullable
as int?,sortBy: null == sortBy ? _self.sortBy : sortBy // ignore: cast_nullable_to_non_nullable
as GameSortField,sortDir: null == sortDir ? _self.sortDir : sortDir // ignore: cast_nullable_to_non_nullable
as SortDirection,
  ));
}

}


/// Adds pattern-matching-related methods to [GameQuery].
extension GameQueryPatterns on GameQuery {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GameQuery value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GameQuery() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GameQuery value)  $default,){
final _that = this;
switch (_that) {
case _GameQuery():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GameQuery value)?  $default,){
final _that = this;
switch (_that) {
case _GameQuery() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int page,  String? name,  int? genreId,  int? platformId,  int? releaseYearFrom,  int? releaseYearTo,  GameSortField sortBy,  SortDirection sortDir)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GameQuery() when $default != null:
return $default(_that.page,_that.name,_that.genreId,_that.platformId,_that.releaseYearFrom,_that.releaseYearTo,_that.sortBy,_that.sortDir);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int page,  String? name,  int? genreId,  int? platformId,  int? releaseYearFrom,  int? releaseYearTo,  GameSortField sortBy,  SortDirection sortDir)  $default,) {final _that = this;
switch (_that) {
case _GameQuery():
return $default(_that.page,_that.name,_that.genreId,_that.platformId,_that.releaseYearFrom,_that.releaseYearTo,_that.sortBy,_that.sortDir);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int page,  String? name,  int? genreId,  int? platformId,  int? releaseYearFrom,  int? releaseYearTo,  GameSortField sortBy,  SortDirection sortDir)?  $default,) {final _that = this;
switch (_that) {
case _GameQuery() when $default != null:
return $default(_that.page,_that.name,_that.genreId,_that.platformId,_that.releaseYearFrom,_that.releaseYearTo,_that.sortBy,_that.sortDir);case _:
  return null;

}
}

}

/// @nodoc


class _GameQuery implements GameQuery {
  const _GameQuery({this.page = 1, this.name, this.genreId, this.platformId, this.releaseYearFrom, this.releaseYearTo, this.sortBy = GameSortField.popularity, this.sortDir = SortDirection.desc});
  

@override@JsonKey() final  int page;
@override final  String? name;
@override final  int? genreId;
@override final  int? platformId;
@override final  int? releaseYearFrom;
@override final  int? releaseYearTo;
@override@JsonKey() final  GameSortField sortBy;
@override@JsonKey() final  SortDirection sortDir;

/// Create a copy of GameQuery
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GameQueryCopyWith<_GameQuery> get copyWith => __$GameQueryCopyWithImpl<_GameQuery>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GameQuery&&(identical(other.page, page) || other.page == page)&&(identical(other.name, name) || other.name == name)&&(identical(other.genreId, genreId) || other.genreId == genreId)&&(identical(other.platformId, platformId) || other.platformId == platformId)&&(identical(other.releaseYearFrom, releaseYearFrom) || other.releaseYearFrom == releaseYearFrom)&&(identical(other.releaseYearTo, releaseYearTo) || other.releaseYearTo == releaseYearTo)&&(identical(other.sortBy, sortBy) || other.sortBy == sortBy)&&(identical(other.sortDir, sortDir) || other.sortDir == sortDir));
}


@override
int get hashCode => Object.hash(runtimeType,page,name,genreId,platformId,releaseYearFrom,releaseYearTo,sortBy,sortDir);

@override
String toString() {
  return 'GameQuery(page: $page, name: $name, genreId: $genreId, platformId: $platformId, releaseYearFrom: $releaseYearFrom, releaseYearTo: $releaseYearTo, sortBy: $sortBy, sortDir: $sortDir)';
}


}

/// @nodoc
abstract mixin class _$GameQueryCopyWith<$Res> implements $GameQueryCopyWith<$Res> {
  factory _$GameQueryCopyWith(_GameQuery value, $Res Function(_GameQuery) _then) = __$GameQueryCopyWithImpl;
@override @useResult
$Res call({
 int page, String? name, int? genreId, int? platformId, int? releaseYearFrom, int? releaseYearTo, GameSortField sortBy, SortDirection sortDir
});




}
/// @nodoc
class __$GameQueryCopyWithImpl<$Res>
    implements _$GameQueryCopyWith<$Res> {
  __$GameQueryCopyWithImpl(this._self, this._then);

  final _GameQuery _self;
  final $Res Function(_GameQuery) _then;

/// Create a copy of GameQuery
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? page = null,Object? name = freezed,Object? genreId = freezed,Object? platformId = freezed,Object? releaseYearFrom = freezed,Object? releaseYearTo = freezed,Object? sortBy = null,Object? sortDir = null,}) {
  return _then(_GameQuery(
page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,genreId: freezed == genreId ? _self.genreId : genreId // ignore: cast_nullable_to_non_nullable
as int?,platformId: freezed == platformId ? _self.platformId : platformId // ignore: cast_nullable_to_non_nullable
as int?,releaseYearFrom: freezed == releaseYearFrom ? _self.releaseYearFrom : releaseYearFrom // ignore: cast_nullable_to_non_nullable
as int?,releaseYearTo: freezed == releaseYearTo ? _self.releaseYearTo : releaseYearTo // ignore: cast_nullable_to_non_nullable
as int?,sortBy: null == sortBy ? _self.sortBy : sortBy // ignore: cast_nullable_to_non_nullable
as GameSortField,sortDir: null == sortDir ? _self.sortDir : sortDir // ignore: cast_nullable_to_non_nullable
as SortDirection,
  ));
}


}

// dart format on
