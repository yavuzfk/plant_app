// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'onboarding_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OnboardingItem {

 String get imagePath; String get titlePrefix; String get titleHighlight; String get description; bool get isWelcomePage;
/// Create a copy of OnboardingItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OnboardingItemCopyWith<OnboardingItem> get copyWith => _$OnboardingItemCopyWithImpl<OnboardingItem>(this as OnboardingItem, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OnboardingItem&&(identical(other.imagePath, imagePath) || other.imagePath == imagePath)&&(identical(other.titlePrefix, titlePrefix) || other.titlePrefix == titlePrefix)&&(identical(other.titleHighlight, titleHighlight) || other.titleHighlight == titleHighlight)&&(identical(other.description, description) || other.description == description)&&(identical(other.isWelcomePage, isWelcomePage) || other.isWelcomePage == isWelcomePage));
}


@override
int get hashCode => Object.hash(runtimeType,imagePath,titlePrefix,titleHighlight,description,isWelcomePage);

@override
String toString() {
  return 'OnboardingItem(imagePath: $imagePath, titlePrefix: $titlePrefix, titleHighlight: $titleHighlight, description: $description, isWelcomePage: $isWelcomePage)';
}


}

/// @nodoc
abstract mixin class $OnboardingItemCopyWith<$Res>  {
  factory $OnboardingItemCopyWith(OnboardingItem value, $Res Function(OnboardingItem) _then) = _$OnboardingItemCopyWithImpl;
@useResult
$Res call({
 String imagePath, String titlePrefix, String titleHighlight, String description, bool isWelcomePage
});




}
/// @nodoc
class _$OnboardingItemCopyWithImpl<$Res>
    implements $OnboardingItemCopyWith<$Res> {
  _$OnboardingItemCopyWithImpl(this._self, this._then);

  final OnboardingItem _self;
  final $Res Function(OnboardingItem) _then;

/// Create a copy of OnboardingItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? imagePath = null,Object? titlePrefix = null,Object? titleHighlight = null,Object? description = null,Object? isWelcomePage = null,}) {
  return _then(_self.copyWith(
imagePath: null == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String,titlePrefix: null == titlePrefix ? _self.titlePrefix : titlePrefix // ignore: cast_nullable_to_non_nullable
as String,titleHighlight: null == titleHighlight ? _self.titleHighlight : titleHighlight // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,isWelcomePage: null == isWelcomePage ? _self.isWelcomePage : isWelcomePage // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [OnboardingItem].
extension OnboardingItemPatterns on OnboardingItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OnboardingItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OnboardingItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OnboardingItem value)  $default,){
final _that = this;
switch (_that) {
case _OnboardingItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OnboardingItem value)?  $default,){
final _that = this;
switch (_that) {
case _OnboardingItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String imagePath,  String titlePrefix,  String titleHighlight,  String description,  bool isWelcomePage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OnboardingItem() when $default != null:
return $default(_that.imagePath,_that.titlePrefix,_that.titleHighlight,_that.description,_that.isWelcomePage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String imagePath,  String titlePrefix,  String titleHighlight,  String description,  bool isWelcomePage)  $default,) {final _that = this;
switch (_that) {
case _OnboardingItem():
return $default(_that.imagePath,_that.titlePrefix,_that.titleHighlight,_that.description,_that.isWelcomePage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String imagePath,  String titlePrefix,  String titleHighlight,  String description,  bool isWelcomePage)?  $default,) {final _that = this;
switch (_that) {
case _OnboardingItem() when $default != null:
return $default(_that.imagePath,_that.titlePrefix,_that.titleHighlight,_that.description,_that.isWelcomePage);case _:
  return null;

}
}

}

/// @nodoc


class _OnboardingItem implements OnboardingItem {
  const _OnboardingItem({required this.imagePath, required this.titlePrefix, required this.titleHighlight, required this.description, this.isWelcomePage = false});
  

@override final  String imagePath;
@override final  String titlePrefix;
@override final  String titleHighlight;
@override final  String description;
@override@JsonKey() final  bool isWelcomePage;

/// Create a copy of OnboardingItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OnboardingItemCopyWith<_OnboardingItem> get copyWith => __$OnboardingItemCopyWithImpl<_OnboardingItem>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnboardingItem&&(identical(other.imagePath, imagePath) || other.imagePath == imagePath)&&(identical(other.titlePrefix, titlePrefix) || other.titlePrefix == titlePrefix)&&(identical(other.titleHighlight, titleHighlight) || other.titleHighlight == titleHighlight)&&(identical(other.description, description) || other.description == description)&&(identical(other.isWelcomePage, isWelcomePage) || other.isWelcomePage == isWelcomePage));
}


@override
int get hashCode => Object.hash(runtimeType,imagePath,titlePrefix,titleHighlight,description,isWelcomePage);

@override
String toString() {
  return 'OnboardingItem(imagePath: $imagePath, titlePrefix: $titlePrefix, titleHighlight: $titleHighlight, description: $description, isWelcomePage: $isWelcomePage)';
}


}

/// @nodoc
abstract mixin class _$OnboardingItemCopyWith<$Res> implements $OnboardingItemCopyWith<$Res> {
  factory _$OnboardingItemCopyWith(_OnboardingItem value, $Res Function(_OnboardingItem) _then) = __$OnboardingItemCopyWithImpl;
@override @useResult
$Res call({
 String imagePath, String titlePrefix, String titleHighlight, String description, bool isWelcomePage
});




}
/// @nodoc
class __$OnboardingItemCopyWithImpl<$Res>
    implements _$OnboardingItemCopyWith<$Res> {
  __$OnboardingItemCopyWithImpl(this._self, this._then);

  final _OnboardingItem _self;
  final $Res Function(_OnboardingItem) _then;

/// Create a copy of OnboardingItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? imagePath = null,Object? titlePrefix = null,Object? titleHighlight = null,Object? description = null,Object? isWelcomePage = null,}) {
  return _then(_OnboardingItem(
imagePath: null == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String,titlePrefix: null == titlePrefix ? _self.titlePrefix : titlePrefix // ignore: cast_nullable_to_non_nullable
as String,titleHighlight: null == titleHighlight ? _self.titleHighlight : titleHighlight // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,isWelcomePage: null == isWelcomePage ? _self.isWelcomePage : isWelcomePage // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
