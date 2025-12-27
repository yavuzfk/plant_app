part of 'onboarding_bloc.dart';

@freezed
class OnboardingEvent with _$OnboardingEvent {
  const factory OnboardingEvent.loadOnboardingData() = _LoadOnboardingData;
  
  const factory OnboardingEvent.pageChanged(int index) = _PageChanged;

  const factory OnboardingEvent.continueButtonPressed() =
      _ContinueButtonPressed;
}
