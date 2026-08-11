// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'game_filters_reference.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NamedOption {

 int get id; String get name;
/// Create a copy of NamedOption
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NamedOptionCopyWith<NamedOption> get copyWith => _$NamedOptionCopyWithImpl<NamedOption>(this as NamedOption, _$identity);

  /// Serializes this NamedOption to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NamedOption&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name);

@override
String toString() {
  return 'NamedOption(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class $NamedOptionCopyWith<$Res>  {
  factory $NamedOptionCopyWith(NamedOption value, $Res Function(NamedOption) _then) = _$NamedOptionCopyWithImpl;
@useResult
$Res call({
 int id, String name
});




}
/// @nodoc
class _$NamedOptionCopyWithImpl<$Res>
    implements $NamedOptionCopyWith<$Res> {
  _$NamedOptionCopyWithImpl(this._self, this._then);

  final NamedOption _self;
  final $Res Function(NamedOption) _then;

/// Create a copy of NamedOption
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [NamedOption].
extension NamedOptionPatterns on NamedOption {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NamedOption value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NamedOption() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NamedOption value)  $default,){
final _that = this;
switch (_that) {
case _NamedOption():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NamedOption value)?  $default,){
final _that = this;
switch (_that) {
case _NamedOption() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NamedOption() when $default != null:
return $default(_that.id,_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name)  $default,) {final _that = this;
switch (_that) {
case _NamedOption():
return $default(_that.id,_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name)?  $default,) {final _that = this;
switch (_that) {
case _NamedOption() when $default != null:
return $default(_that.id,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NamedOption implements NamedOption {
  const _NamedOption({required this.id, required this.name});
  factory _NamedOption.fromJson(Map<String, dynamic> json) => _$NamedOptionFromJson(json);

@override final  int id;
@override final  String name;

/// Create a copy of NamedOption
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NamedOptionCopyWith<_NamedOption> get copyWith => __$NamedOptionCopyWithImpl<_NamedOption>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NamedOptionToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NamedOption&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name);

@override
String toString() {
  return 'NamedOption(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class _$NamedOptionCopyWith<$Res> implements $NamedOptionCopyWith<$Res> {
  factory _$NamedOptionCopyWith(_NamedOption value, $Res Function(_NamedOption) _then) = __$NamedOptionCopyWithImpl;
@override @useResult
$Res call({
 int id, String name
});




}
/// @nodoc
class __$NamedOptionCopyWithImpl<$Res>
    implements _$NamedOptionCopyWith<$Res> {
  __$NamedOptionCopyWithImpl(this._self, this._then);

  final _NamedOption _self;
  final $Res Function(_NamedOption) _then;

/// Create a copy of NamedOption
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,}) {
  return _then(_NamedOption(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$GameFiltersReference {

 List<NamedOption> get genres; List<NamedOption> get platforms; int? get releaseYearMin; int? get releaseYearMax;
/// Create a copy of GameFiltersReference
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GameFiltersReferenceCopyWith<GameFiltersReference> get copyWith => _$GameFiltersReferenceCopyWithImpl<GameFiltersReference>(this as GameFiltersReference, _$identity);

  /// Serializes this GameFiltersReference to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GameFiltersReference&&const DeepCollectionEquality().equals(other.genres, genres)&&const DeepCollectionEquality().equals(other.platforms, platforms)&&(identical(other.releaseYearMin, releaseYearMin) || other.releaseYearMin == releaseYearMin)&&(identical(other.releaseYearMax, releaseYearMax) || other.releaseYearMax == releaseYearMax));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(genres),const DeepCollectionEquality().hash(platforms),releaseYearMin,releaseYearMax);

@override
String toString() {
  return 'GameFiltersReference(genres: $genres, platforms: $platforms, releaseYearMin: $releaseYearMin, releaseYearMax: $releaseYearMax)';
}


}

/// @nodoc
abstract mixin class $GameFiltersReferenceCopyWith<$Res>  {
  factory $GameFiltersReferenceCopyWith(GameFiltersReference value, $Res Function(GameFiltersReference) _then) = _$GameFiltersReferenceCopyWithImpl;
@useResult
$Res call({
 List<NamedOption> genres, List<NamedOption> platforms, int? releaseYearMin, int? releaseYearMax
});




}
/// @nodoc
class _$GameFiltersReferenceCopyWithImpl<$Res>
    implements $GameFiltersReferenceCopyWith<$Res> {
  _$GameFiltersReferenceCopyWithImpl(this._self, this._then);

  final GameFiltersReference _self;
  final $Res Function(GameFiltersReference) _then;

/// Create a copy of GameFiltersReference
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? genres = null,Object? platforms = null,Object? releaseYearMin = freezed,Object? releaseYearMax = freezed,}) {
  return _then(_self.copyWith(
genres: null == genres ? _self.genres : genres // ignore: cast_nullable_to_non_nullable
as List<NamedOption>,platforms: null == platforms ? _self.platforms : platforms // ignore: cast_nullable_to_non_nullable
as List<NamedOption>,releaseYearMin: freezed == releaseYearMin ? _self.releaseYearMin : releaseYearMin // ignore: cast_nullable_to_non_nullable
as int?,releaseYearMax: freezed == releaseYearMax ? _self.releaseYearMax : releaseYearMax // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [GameFiltersReference].
extension GameFiltersReferencePatterns on GameFiltersReference {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GameFiltersReference value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GameFiltersReference() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GameFiltersReference value)  $default,){
final _that = this;
switch (_that) {
case _GameFiltersReference():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GameFiltersReference value)?  $default,){
final _that = this;
switch (_that) {
case _GameFiltersReference() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<NamedOption> genres,  List<NamedOption> platforms,  int? releaseYearMin,  int? releaseYearMax)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GameFiltersReference() when $default != null:
return $default(_that.genres,_that.platforms,_that.releaseYearMin,_that.releaseYearMax);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<NamedOption> genres,  List<NamedOption> platforms,  int? releaseYearMin,  int? releaseYearMax)  $default,) {final _that = this;
switch (_that) {
case _GameFiltersReference():
return $default(_that.genres,_that.platforms,_that.releaseYearMin,_that.releaseYearMax);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<NamedOption> genres,  List<NamedOption> platforms,  int? releaseYearMin,  int? releaseYearMax)?  $default,) {final _that = this;
switch (_that) {
case _GameFiltersReference() when $default != null:
return $default(_that.genres,_that.platforms,_that.releaseYearMin,_that.releaseYearMax);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GameFiltersReference implements GameFiltersReference {
  const _GameFiltersReference({final  List<NamedOption> genres = const [], final  List<NamedOption> platforms = const [], this.releaseYearMin, this.releaseYearMax}): _genres = genres,_platforms = platforms;
  factory _GameFiltersReference.fromJson(Map<String, dynamic> json) => _$GameFiltersReferenceFromJson(json);

 final  List<NamedOption> _genres;
@override@JsonKey() List<NamedOption> get genres {
  if (_genres is EqualUnmodifiableListView) return _genres;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_genres);
}

 final  List<NamedOption> _platforms;
@override@JsonKey() List<NamedOption> get platforms {
  if (_platforms is EqualUnmodifiableListView) return _platforms;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_platforms);
}

@override final  int? releaseYearMin;
@override final  int? releaseYearMax;

/// Create a copy of GameFiltersReference
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GameFiltersReferenceCopyWith<_GameFiltersReference> get copyWith => __$GameFiltersReferenceCopyWithImpl<_GameFiltersReference>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GameFiltersReferenceToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GameFiltersReference&&const DeepCollectionEquality().equals(other._genres, _genres)&&const DeepCollectionEquality().equals(other._platforms, _platforms)&&(identical(other.releaseYearMin, releaseYearMin) || other.releaseYearMin == releaseYearMin)&&(identical(other.releaseYearMax, releaseYearMax) || other.releaseYearMax == releaseYearMax));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_genres),const DeepCollectionEquality().hash(_platforms),releaseYearMin,releaseYearMax);

@override
String toString() {
  return 'GameFiltersReference(genres: $genres, platforms: $platforms, releaseYearMin: $releaseYearMin, releaseYearMax: $releaseYearMax)';
}


}

/// @nodoc
abstract mixin class _$GameFiltersReferenceCopyWith<$Res> implements $GameFiltersReferenceCopyWith<$Res> {
  factory _$GameFiltersReferenceCopyWith(_GameFiltersReference value, $Res Function(_GameFiltersReference) _then) = __$GameFiltersReferenceCopyWithImpl;
@override @useResult
$Res call({
 List<NamedOption> genres, List<NamedOption> platforms, int? releaseYearMin, int? releaseYearMax
});




}
/// @nodoc
class __$GameFiltersReferenceCopyWithImpl<$Res>
    implements _$GameFiltersReferenceCopyWith<$Res> {
  __$GameFiltersReferenceCopyWithImpl(this._self, this._then);

  final _GameFiltersReference _self;
  final $Res Function(_GameFiltersReference) _then;

/// Create a copy of GameFiltersReference
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? genres = null,Object? platforms = null,Object? releaseYearMin = freezed,Object? releaseYearMax = freezed,}) {
  return _then(_GameFiltersReference(
genres: null == genres ? _self._genres : genres // ignore: cast_nullable_to_non_nullable
as List<NamedOption>,platforms: null == platforms ? _self._platforms : platforms // ignore: cast_nullable_to_non_nullable
as List<NamedOption>,releaseYearMin: freezed == releaseYearMin ? _self.releaseYearMin : releaseYearMin // ignore: cast_nullable_to_non_nullable
as int?,releaseYearMax: freezed == releaseYearMax ? _self.releaseYearMax : releaseYearMax // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
