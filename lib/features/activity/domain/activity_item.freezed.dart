// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'activity_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ActivityItem {

 Take get take;
/// Create a copy of ActivityItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ActivityItemCopyWith<ActivityItem> get copyWith => _$ActivityItemCopyWithImpl<ActivityItem>(this as ActivityItem, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ActivityItem&&(identical(other.take, take) || other.take == take));
}


@override
int get hashCode => Object.hash(runtimeType,take);

@override
String toString() {
  return 'ActivityItem(take: $take)';
}


}

/// @nodoc
abstract mixin class $ActivityItemCopyWith<$Res>  {
  factory $ActivityItemCopyWith(ActivityItem value, $Res Function(ActivityItem) _then) = _$ActivityItemCopyWithImpl;
@useResult
$Res call({
 Take take
});


$TakeCopyWith<$Res> get take;

}
/// @nodoc
class _$ActivityItemCopyWithImpl<$Res>
    implements $ActivityItemCopyWith<$Res> {
  _$ActivityItemCopyWithImpl(this._self, this._then);

  final ActivityItem _self;
  final $Res Function(ActivityItem) _then;

/// Create a copy of ActivityItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? take = null,}) {
  return _then(_self.copyWith(
take: null == take ? _self.take : take // ignore: cast_nullable_to_non_nullable
as Take,
  ));
}
/// Create a copy of ActivityItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TakeCopyWith<$Res> get take {
  
  return $TakeCopyWith<$Res>(_self.take, (value) {
    return _then(_self.copyWith(take: value));
  });
}
}


/// Adds pattern-matching-related methods to [ActivityItem].
extension ActivityItemPatterns on ActivityItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( TakeActivity value)?  take,required TResult orElse(),}){
final _that = this;
switch (_that) {
case TakeActivity() when take != null:
return take(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( TakeActivity value)  take,}){
final _that = this;
switch (_that) {
case TakeActivity():
return take(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( TakeActivity value)?  take,}){
final _that = this;
switch (_that) {
case TakeActivity() when take != null:
return take(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( Take take)?  take,required TResult orElse(),}) {final _that = this;
switch (_that) {
case TakeActivity() when take != null:
return take(_that.take);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( Take take)  take,}) {final _that = this;
switch (_that) {
case TakeActivity():
return take(_that.take);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( Take take)?  take,}) {final _that = this;
switch (_that) {
case TakeActivity() when take != null:
return take(_that.take);case _:
  return null;

}
}

}

/// @nodoc


class TakeActivity implements ActivityItem {
  const TakeActivity(this.take);
  

@override final  Take take;

/// Create a copy of ActivityItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TakeActivityCopyWith<TakeActivity> get copyWith => _$TakeActivityCopyWithImpl<TakeActivity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TakeActivity&&(identical(other.take, take) || other.take == take));
}


@override
int get hashCode => Object.hash(runtimeType,take);

@override
String toString() {
  return 'ActivityItem.take(take: $take)';
}


}

/// @nodoc
abstract mixin class $TakeActivityCopyWith<$Res> implements $ActivityItemCopyWith<$Res> {
  factory $TakeActivityCopyWith(TakeActivity value, $Res Function(TakeActivity) _then) = _$TakeActivityCopyWithImpl;
@override @useResult
$Res call({
 Take take
});


@override $TakeCopyWith<$Res> get take;

}
/// @nodoc
class _$TakeActivityCopyWithImpl<$Res>
    implements $TakeActivityCopyWith<$Res> {
  _$TakeActivityCopyWithImpl(this._self, this._then);

  final TakeActivity _self;
  final $Res Function(TakeActivity) _then;

/// Create a copy of ActivityItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? take = null,}) {
  return _then(TakeActivity(
null == take ? _self.take : take // ignore: cast_nullable_to_non_nullable
as Take,
  ));
}

/// Create a copy of ActivityItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TakeCopyWith<$Res> get take {
  
  return $TakeCopyWith<$Res>(_self.take, (value) {
    return _then(_self.copyWith(take: value));
  });
}
}

// dart format on
