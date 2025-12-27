import 'package:freezed_annotation/freezed_annotation.dart';

part 'onboarding_item.freezed.dart';

@freezed
abstract class OnboardingItem with _$OnboardingItem {
  const factory OnboardingItem({
    required String imagePath,
    required String titlePrefix,
    required String titleHighlight,
    required String description,
    @Default(false) bool isWelcomePage,
  }) = _OnboardingItem;
}
