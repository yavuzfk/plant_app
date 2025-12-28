// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'paywall_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PaywallEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaywallEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PaywallEvent()';
}


}

/// @nodoc
class $PaywallEventCopyWith<$Res>  {
$PaywallEventCopyWith(PaywallEvent _, $Res Function(PaywallEvent) __);
}


/// Adds pattern-matching-related methods to [PaywallEvent].
extension PaywallEventPatterns on PaywallEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _LoadPaywallData value)?  loadPaywallData,TResult Function( _PlanSelected value)?  planSelected,TResult Function( _ClosePressed value)?  closePressed,TResult Function( _StartSubscription value)?  startSubscription,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoadPaywallData() when loadPaywallData != null:
return loadPaywallData(_that);case _PlanSelected() when planSelected != null:
return planSelected(_that);case _ClosePressed() when closePressed != null:
return closePressed(_that);case _StartSubscription() when startSubscription != null:
return startSubscription(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _LoadPaywallData value)  loadPaywallData,required TResult Function( _PlanSelected value)  planSelected,required TResult Function( _ClosePressed value)  closePressed,required TResult Function( _StartSubscription value)  startSubscription,}){
final _that = this;
switch (_that) {
case _LoadPaywallData():
return loadPaywallData(_that);case _PlanSelected():
return planSelected(_that);case _ClosePressed():
return closePressed(_that);case _StartSubscription():
return startSubscription(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _LoadPaywallData value)?  loadPaywallData,TResult? Function( _PlanSelected value)?  planSelected,TResult? Function( _ClosePressed value)?  closePressed,TResult? Function( _StartSubscription value)?  startSubscription,}){
final _that = this;
switch (_that) {
case _LoadPaywallData() when loadPaywallData != null:
return loadPaywallData(_that);case _PlanSelected() when planSelected != null:
return planSelected(_that);case _ClosePressed() when closePressed != null:
return closePressed(_that);case _StartSubscription() when startSubscription != null:
return startSubscription(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loadPaywallData,TResult Function( String planId)?  planSelected,TResult Function()?  closePressed,TResult Function()?  startSubscription,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoadPaywallData() when loadPaywallData != null:
return loadPaywallData();case _PlanSelected() when planSelected != null:
return planSelected(_that.planId);case _ClosePressed() when closePressed != null:
return closePressed();case _StartSubscription() when startSubscription != null:
return startSubscription();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loadPaywallData,required TResult Function( String planId)  planSelected,required TResult Function()  closePressed,required TResult Function()  startSubscription,}) {final _that = this;
switch (_that) {
case _LoadPaywallData():
return loadPaywallData();case _PlanSelected():
return planSelected(_that.planId);case _ClosePressed():
return closePressed();case _StartSubscription():
return startSubscription();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loadPaywallData,TResult? Function( String planId)?  planSelected,TResult? Function()?  closePressed,TResult? Function()?  startSubscription,}) {final _that = this;
switch (_that) {
case _LoadPaywallData() when loadPaywallData != null:
return loadPaywallData();case _PlanSelected() when planSelected != null:
return planSelected(_that.planId);case _ClosePressed() when closePressed != null:
return closePressed();case _StartSubscription() when startSubscription != null:
return startSubscription();case _:
  return null;

}
}

}

/// @nodoc


class _LoadPaywallData implements PaywallEvent {
  const _LoadPaywallData();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadPaywallData);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PaywallEvent.loadPaywallData()';
}


}




/// @nodoc


class _PlanSelected implements PaywallEvent {
  const _PlanSelected(this.planId);
  

 final  String planId;

/// Create a copy of PaywallEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlanSelectedCopyWith<_PlanSelected> get copyWith => __$PlanSelectedCopyWithImpl<_PlanSelected>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlanSelected&&(identical(other.planId, planId) || other.planId == planId));
}


@override
int get hashCode => Object.hash(runtimeType,planId);

@override
String toString() {
  return 'PaywallEvent.planSelected(planId: $planId)';
}


}

/// @nodoc
abstract mixin class _$PlanSelectedCopyWith<$Res> implements $PaywallEventCopyWith<$Res> {
  factory _$PlanSelectedCopyWith(_PlanSelected value, $Res Function(_PlanSelected) _then) = __$PlanSelectedCopyWithImpl;
@useResult
$Res call({
 String planId
});




}
/// @nodoc
class __$PlanSelectedCopyWithImpl<$Res>
    implements _$PlanSelectedCopyWith<$Res> {
  __$PlanSelectedCopyWithImpl(this._self, this._then);

  final _PlanSelected _self;
  final $Res Function(_PlanSelected) _then;

/// Create a copy of PaywallEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? planId = null,}) {
  return _then(_PlanSelected(
null == planId ? _self.planId : planId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _ClosePressed implements PaywallEvent {
  const _ClosePressed();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClosePressed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PaywallEvent.closePressed()';
}


}




/// @nodoc


class _StartSubscription implements PaywallEvent {
  const _StartSubscription();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StartSubscription);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PaywallEvent.startSubscription()';
}


}




/// @nodoc
mixin _$PaywallState {

 PaywallData? get paywallData; String? get selectedPlanId; bool get isLoading; bool get isClosed; String? get errorMessage;
/// Create a copy of PaywallState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaywallStateCopyWith<PaywallState> get copyWith => _$PaywallStateCopyWithImpl<PaywallState>(this as PaywallState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaywallState&&(identical(other.paywallData, paywallData) || other.paywallData == paywallData)&&(identical(other.selectedPlanId, selectedPlanId) || other.selectedPlanId == selectedPlanId)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isClosed, isClosed) || other.isClosed == isClosed)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,paywallData,selectedPlanId,isLoading,isClosed,errorMessage);

@override
String toString() {
  return 'PaywallState(paywallData: $paywallData, selectedPlanId: $selectedPlanId, isLoading: $isLoading, isClosed: $isClosed, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $PaywallStateCopyWith<$Res>  {
  factory $PaywallStateCopyWith(PaywallState value, $Res Function(PaywallState) _then) = _$PaywallStateCopyWithImpl;
@useResult
$Res call({
 PaywallData? paywallData, String? selectedPlanId, bool isLoading, bool isClosed, String? errorMessage
});


$PaywallDataCopyWith<$Res>? get paywallData;

}
/// @nodoc
class _$PaywallStateCopyWithImpl<$Res>
    implements $PaywallStateCopyWith<$Res> {
  _$PaywallStateCopyWithImpl(this._self, this._then);

  final PaywallState _self;
  final $Res Function(PaywallState) _then;

/// Create a copy of PaywallState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? paywallData = freezed,Object? selectedPlanId = freezed,Object? isLoading = null,Object? isClosed = null,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
paywallData: freezed == paywallData ? _self.paywallData : paywallData // ignore: cast_nullable_to_non_nullable
as PaywallData?,selectedPlanId: freezed == selectedPlanId ? _self.selectedPlanId : selectedPlanId // ignore: cast_nullable_to_non_nullable
as String?,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isClosed: null == isClosed ? _self.isClosed : isClosed // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of PaywallState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PaywallDataCopyWith<$Res>? get paywallData {
    if (_self.paywallData == null) {
    return null;
  }

  return $PaywallDataCopyWith<$Res>(_self.paywallData!, (value) {
    return _then(_self.copyWith(paywallData: value));
  });
}
}


/// Adds pattern-matching-related methods to [PaywallState].
extension PaywallStatePatterns on PaywallState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PaywallState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PaywallState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PaywallState value)  $default,){
final _that = this;
switch (_that) {
case _PaywallState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PaywallState value)?  $default,){
final _that = this;
switch (_that) {
case _PaywallState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PaywallData? paywallData,  String? selectedPlanId,  bool isLoading,  bool isClosed,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PaywallState() when $default != null:
return $default(_that.paywallData,_that.selectedPlanId,_that.isLoading,_that.isClosed,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PaywallData? paywallData,  String? selectedPlanId,  bool isLoading,  bool isClosed,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _PaywallState():
return $default(_that.paywallData,_that.selectedPlanId,_that.isLoading,_that.isClosed,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PaywallData? paywallData,  String? selectedPlanId,  bool isLoading,  bool isClosed,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _PaywallState() when $default != null:
return $default(_that.paywallData,_that.selectedPlanId,_that.isLoading,_that.isClosed,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _PaywallState implements PaywallState {
  const _PaywallState({this.paywallData, this.selectedPlanId, this.isLoading = true, this.isClosed = false, this.errorMessage});
  

@override final  PaywallData? paywallData;
@override final  String? selectedPlanId;
@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  bool isClosed;
@override final  String? errorMessage;

/// Create a copy of PaywallState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaywallStateCopyWith<_PaywallState> get copyWith => __$PaywallStateCopyWithImpl<_PaywallState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaywallState&&(identical(other.paywallData, paywallData) || other.paywallData == paywallData)&&(identical(other.selectedPlanId, selectedPlanId) || other.selectedPlanId == selectedPlanId)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isClosed, isClosed) || other.isClosed == isClosed)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,paywallData,selectedPlanId,isLoading,isClosed,errorMessage);

@override
String toString() {
  return 'PaywallState(paywallData: $paywallData, selectedPlanId: $selectedPlanId, isLoading: $isLoading, isClosed: $isClosed, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$PaywallStateCopyWith<$Res> implements $PaywallStateCopyWith<$Res> {
  factory _$PaywallStateCopyWith(_PaywallState value, $Res Function(_PaywallState) _then) = __$PaywallStateCopyWithImpl;
@override @useResult
$Res call({
 PaywallData? paywallData, String? selectedPlanId, bool isLoading, bool isClosed, String? errorMessage
});


@override $PaywallDataCopyWith<$Res>? get paywallData;

}
/// @nodoc
class __$PaywallStateCopyWithImpl<$Res>
    implements _$PaywallStateCopyWith<$Res> {
  __$PaywallStateCopyWithImpl(this._self, this._then);

  final _PaywallState _self;
  final $Res Function(_PaywallState) _then;

/// Create a copy of PaywallState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? paywallData = freezed,Object? selectedPlanId = freezed,Object? isLoading = null,Object? isClosed = null,Object? errorMessage = freezed,}) {
  return _then(_PaywallState(
paywallData: freezed == paywallData ? _self.paywallData : paywallData // ignore: cast_nullable_to_non_nullable
as PaywallData?,selectedPlanId: freezed == selectedPlanId ? _self.selectedPlanId : selectedPlanId // ignore: cast_nullable_to_non_nullable
as String?,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isClosed: null == isClosed ? _self.isClosed : isClosed // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of PaywallState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PaywallDataCopyWith<$Res>? get paywallData {
    if (_self.paywallData == null) {
    return null;
  }

  return $PaywallDataCopyWith<$Res>(_self.paywallData!, (value) {
    return _then(_self.copyWith(paywallData: value));
  });
}
}

// dart format on
