// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'paywall_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PaywallData {

 String get title; String get subtitle; List<PremiumFeature> get features; List<SubscriptionPlan> get plans; String get ctaButtonText; String? get termsUrl; String? get privacyUrl;
/// Create a copy of PaywallData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaywallDataCopyWith<PaywallData> get copyWith => _$PaywallDataCopyWithImpl<PaywallData>(this as PaywallData, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaywallData&&(identical(other.title, title) || other.title == title)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle)&&const DeepCollectionEquality().equals(other.features, features)&&const DeepCollectionEquality().equals(other.plans, plans)&&(identical(other.ctaButtonText, ctaButtonText) || other.ctaButtonText == ctaButtonText)&&(identical(other.termsUrl, termsUrl) || other.termsUrl == termsUrl)&&(identical(other.privacyUrl, privacyUrl) || other.privacyUrl == privacyUrl));
}


@override
int get hashCode => Object.hash(runtimeType,title,subtitle,const DeepCollectionEquality().hash(features),const DeepCollectionEquality().hash(plans),ctaButtonText,termsUrl,privacyUrl);

@override
String toString() {
  return 'PaywallData(title: $title, subtitle: $subtitle, features: $features, plans: $plans, ctaButtonText: $ctaButtonText, termsUrl: $termsUrl, privacyUrl: $privacyUrl)';
}


}

/// @nodoc
abstract mixin class $PaywallDataCopyWith<$Res>  {
  factory $PaywallDataCopyWith(PaywallData value, $Res Function(PaywallData) _then) = _$PaywallDataCopyWithImpl;
@useResult
$Res call({
 String title, String subtitle, List<PremiumFeature> features, List<SubscriptionPlan> plans, String ctaButtonText, String? termsUrl, String? privacyUrl
});




}
/// @nodoc
class _$PaywallDataCopyWithImpl<$Res>
    implements $PaywallDataCopyWith<$Res> {
  _$PaywallDataCopyWithImpl(this._self, this._then);

  final PaywallData _self;
  final $Res Function(PaywallData) _then;

/// Create a copy of PaywallData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? subtitle = null,Object? features = null,Object? plans = null,Object? ctaButtonText = null,Object? termsUrl = freezed,Object? privacyUrl = freezed,}) {
  return _then(_self.copyWith(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subtitle: null == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String,features: null == features ? _self.features : features // ignore: cast_nullable_to_non_nullable
as List<PremiumFeature>,plans: null == plans ? _self.plans : plans // ignore: cast_nullable_to_non_nullable
as List<SubscriptionPlan>,ctaButtonText: null == ctaButtonText ? _self.ctaButtonText : ctaButtonText // ignore: cast_nullable_to_non_nullable
as String,termsUrl: freezed == termsUrl ? _self.termsUrl : termsUrl // ignore: cast_nullable_to_non_nullable
as String?,privacyUrl: freezed == privacyUrl ? _self.privacyUrl : privacyUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PaywallData].
extension PaywallDataPatterns on PaywallData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PaywallData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PaywallData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PaywallData value)  $default,){
final _that = this;
switch (_that) {
case _PaywallData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PaywallData value)?  $default,){
final _that = this;
switch (_that) {
case _PaywallData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String title,  String subtitle,  List<PremiumFeature> features,  List<SubscriptionPlan> plans,  String ctaButtonText,  String? termsUrl,  String? privacyUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PaywallData() when $default != null:
return $default(_that.title,_that.subtitle,_that.features,_that.plans,_that.ctaButtonText,_that.termsUrl,_that.privacyUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String title,  String subtitle,  List<PremiumFeature> features,  List<SubscriptionPlan> plans,  String ctaButtonText,  String? termsUrl,  String? privacyUrl)  $default,) {final _that = this;
switch (_that) {
case _PaywallData():
return $default(_that.title,_that.subtitle,_that.features,_that.plans,_that.ctaButtonText,_that.termsUrl,_that.privacyUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String title,  String subtitle,  List<PremiumFeature> features,  List<SubscriptionPlan> plans,  String ctaButtonText,  String? termsUrl,  String? privacyUrl)?  $default,) {final _that = this;
switch (_that) {
case _PaywallData() when $default != null:
return $default(_that.title,_that.subtitle,_that.features,_that.plans,_that.ctaButtonText,_that.termsUrl,_that.privacyUrl);case _:
  return null;

}
}

}

/// @nodoc


class _PaywallData implements PaywallData {
  const _PaywallData({required this.title, required this.subtitle, required final  List<PremiumFeature> features, required final  List<SubscriptionPlan> plans, required this.ctaButtonText, this.termsUrl, this.privacyUrl}): _features = features,_plans = plans;
  

@override final  String title;
@override final  String subtitle;
 final  List<PremiumFeature> _features;
@override List<PremiumFeature> get features {
  if (_features is EqualUnmodifiableListView) return _features;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_features);
}

 final  List<SubscriptionPlan> _plans;
@override List<SubscriptionPlan> get plans {
  if (_plans is EqualUnmodifiableListView) return _plans;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_plans);
}

@override final  String ctaButtonText;
@override final  String? termsUrl;
@override final  String? privacyUrl;

/// Create a copy of PaywallData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaywallDataCopyWith<_PaywallData> get copyWith => __$PaywallDataCopyWithImpl<_PaywallData>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaywallData&&(identical(other.title, title) || other.title == title)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle)&&const DeepCollectionEquality().equals(other._features, _features)&&const DeepCollectionEquality().equals(other._plans, _plans)&&(identical(other.ctaButtonText, ctaButtonText) || other.ctaButtonText == ctaButtonText)&&(identical(other.termsUrl, termsUrl) || other.termsUrl == termsUrl)&&(identical(other.privacyUrl, privacyUrl) || other.privacyUrl == privacyUrl));
}


@override
int get hashCode => Object.hash(runtimeType,title,subtitle,const DeepCollectionEquality().hash(_features),const DeepCollectionEquality().hash(_plans),ctaButtonText,termsUrl,privacyUrl);

@override
String toString() {
  return 'PaywallData(title: $title, subtitle: $subtitle, features: $features, plans: $plans, ctaButtonText: $ctaButtonText, termsUrl: $termsUrl, privacyUrl: $privacyUrl)';
}


}

/// @nodoc
abstract mixin class _$PaywallDataCopyWith<$Res> implements $PaywallDataCopyWith<$Res> {
  factory _$PaywallDataCopyWith(_PaywallData value, $Res Function(_PaywallData) _then) = __$PaywallDataCopyWithImpl;
@override @useResult
$Res call({
 String title, String subtitle, List<PremiumFeature> features, List<SubscriptionPlan> plans, String ctaButtonText, String? termsUrl, String? privacyUrl
});




}
/// @nodoc
class __$PaywallDataCopyWithImpl<$Res>
    implements _$PaywallDataCopyWith<$Res> {
  __$PaywallDataCopyWithImpl(this._self, this._then);

  final _PaywallData _self;
  final $Res Function(_PaywallData) _then;

/// Create a copy of PaywallData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? subtitle = null,Object? features = null,Object? plans = null,Object? ctaButtonText = null,Object? termsUrl = freezed,Object? privacyUrl = freezed,}) {
  return _then(_PaywallData(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subtitle: null == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String,features: null == features ? _self._features : features // ignore: cast_nullable_to_non_nullable
as List<PremiumFeature>,plans: null == plans ? _self._plans : plans // ignore: cast_nullable_to_non_nullable
as List<SubscriptionPlan>,ctaButtonText: null == ctaButtonText ? _self.ctaButtonText : ctaButtonText // ignore: cast_nullable_to_non_nullable
as String,termsUrl: freezed == termsUrl ? _self.termsUrl : termsUrl // ignore: cast_nullable_to_non_nullable
as String?,privacyUrl: freezed == privacyUrl ? _self.privacyUrl : privacyUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
