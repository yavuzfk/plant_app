part of 'paywall_bloc.dart';

@freezed
abstract class PaywallState with _$PaywallState {
  const factory PaywallState({
    PaywallData? paywallData,
    String? selectedPlanId,
    @Default(true) bool isLoading,
    @Default(false) bool isClosed,
    String? errorMessage,
  }) = _PaywallState;
}

