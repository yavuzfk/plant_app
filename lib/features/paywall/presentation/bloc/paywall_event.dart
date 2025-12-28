part of 'paywall_bloc.dart';

@freezed
class PaywallEvent with _$PaywallEvent {
  const factory PaywallEvent.loadPaywallData() = _LoadPaywallData;
  
  const factory PaywallEvent.planSelected(String planId) = _PlanSelected;

  const factory PaywallEvent.closePressed() = _ClosePressed;

  const factory PaywallEvent.startSubscription() = _StartSubscription;
}

