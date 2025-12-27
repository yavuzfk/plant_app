part of 'onboarding_bloc.dart';

@freezed
abstract class OnboardingState with _$OnboardingState {
  const factory OnboardingState({
    @Default(0) int currentIndex,
    @Default(false) bool isCompleted,
    @Default([]) List<OnboardingItem> items,
    @Default(true) bool isLoading,
    String? errorMessage,
  }) = _OnboardingState;
}
