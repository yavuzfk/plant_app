// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'premium_feature.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PremiumFeature {

 String get icon; String get title; String get description;
/// Create a copy of PremiumFeature
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PremiumFeatureCopyWith<PremiumFeature> get copyWith => _$PremiumFeatureCopyWithImpl<PremiumFeature>(this as PremiumFeature, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PremiumFeature&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description));
}


@override
int get hashCode => Object.hash(runtimeType,icon,title,description);

@override
String toString() {
  return 'PremiumFeature(icon: $icon, title: $title, description: $description)';
}


}

/// @nodoc
abstract mixin class $PremiumFeatureCopyWith<$Res>  {
  factory $PremiumFeatureCopyWith(PremiumFeature value, $Res Function(PremiumFeature) _then) = _$PremiumFeatureCopyWithImpl;
@useResult
$Res call({
 String icon, String title, String description
});




}
/// @nodoc
class _$PremiumFeatureCopyWithImpl<$Res>
    implements $PremiumFeatureCopyWith<$Res> {
  _$PremiumFeatureCopyWithImpl(this._self, this._then);

  final PremiumFeature _self;
  final $Res Function(PremiumFeature) _then;

/// Create a copy of PremiumFeature
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? icon = null,Object? title = null,Object? description = null,}) {
  return _then(_self.copyWith(
icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PremiumFeature].
extension PremiumFeaturePatterns on PremiumFeature {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PremiumFeature value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PremiumFeature() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PremiumFeature value)  $default,){
final _that = this;
switch (_that) {
case _PremiumFeature():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PremiumFeature value)?  $default,){
final _that = this;
switch (_that) {
case _PremiumFeature() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String icon,  String title,  String description)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PremiumFeature() when $default != null:
return $default(_that.icon,_that.title,_that.description);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String icon,  String title,  String description)  $default,) {final _that = this;
switch (_that) {
case _PremiumFeature():
return $default(_that.icon,_that.title,_that.description);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String icon,  String title,  String description)?  $default,) {final _that = this;
switch (_that) {
case _PremiumFeature() when $default != null:
return $default(_that.icon,_that.title,_that.description);case _:
  return null;

}
}

}

/// @nodoc


class _PremiumFeature implements PremiumFeature {
  const _PremiumFeature({required this.icon, required this.title, required this.description});
  

@override final  String icon;
@override final  String title;
@override final  String description;

/// Create a copy of PremiumFeature
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PremiumFeatureCopyWith<_PremiumFeature> get copyWith => __$PremiumFeatureCopyWithImpl<_PremiumFeature>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PremiumFeature&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description));
}


@override
int get hashCode => Object.hash(runtimeType,icon,title,description);

@override
String toString() {
  return 'PremiumFeature(icon: $icon, title: $title, description: $description)';
}


}

/// @nodoc
abstract mixin class _$PremiumFeatureCopyWith<$Res> implements $PremiumFeatureCopyWith<$Res> {
  factory _$PremiumFeatureCopyWith(_PremiumFeature value, $Res Function(_PremiumFeature) _then) = __$PremiumFeatureCopyWithImpl;
@override @useResult
$Res call({
 String icon, String title, String description
});




}
/// @nodoc
class __$PremiumFeatureCopyWithImpl<$Res>
    implements _$PremiumFeatureCopyWith<$Res> {
  __$PremiumFeatureCopyWithImpl(this._self, this._then);

  final _PremiumFeature _self;
  final $Res Function(_PremiumFeature) _then;

/// Create a copy of PremiumFeature
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? icon = null,Object? title = null,Object? description = null,}) {
  return _then(_PremiumFeature(
icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
