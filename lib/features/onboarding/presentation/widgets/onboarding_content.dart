import 'package:flutter/material.dart';
import 'package:plant_app/core/constants/app_constants.dart';
import 'package:plant_app/core/theme/app_colors.dart';
import 'package:plant_app/features/onboarding/domain/entities/onboarding_item.dart';

class OnboardingContent extends StatelessWidget {
  final OnboardingItem item;

  const OnboardingContent({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppConstants.defaultPadding,
        ),
        child: Column(
          children: [
            const SizedBox(height: AppConstants.onboardingTopSpacing),
            // Title at top
            _buildTitle(),
            if (item.description.isNotEmpty) ...[
              const SizedBox(height: AppConstants.spacingDefault),
              _buildDescription(),
            ],
            const Spacer(),
            // Image in center/bottom - larger
            _buildImage(size),
            const SizedBox(height: AppConstants.onboardingBottomSpacing),
          ],
        ),
      ),
    );
  }

  Widget _buildTitle() {
    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        style: const TextStyle(
          fontSize: AppConstants.fontSizeOnboardingTitle,
          fontWeight: FontWeight.w800,
          color: AppColors.textMain,
          height: AppConstants.lineHeightCompact,
          letterSpacing: AppConstants.letterSpacingTight,
        ),
        children: [
          TextSpan(text: item.titlePrefix),
          TextSpan(
            text: item.titleHighlight,
            style: const TextStyle(
              decoration: TextDecoration.underline,
              decorationColor: AppColors.textMain,
              decorationThickness: AppConstants.borderWidthThick,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDescription() {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppConstants.onboardingHorizontalPadding,
      ),
      child: Text(
        item.description,
        textAlign: TextAlign.center,
        style: const TextStyle(
          fontSize: AppConstants.fontSizeSubtitle,
          color: AppColors.textSecondary,
          height: AppConstants.lineHeightMedium,
          letterSpacing: AppConstants.letterSpacingLoose,
        ),
      ),
    );
  }

  Widget _buildImage(Size size) {
    return Flexible(
      child: Container(
        constraints: BoxConstraints(
          maxHeight: size.height * 0.55,
          minHeight: size.height * 0.4,
        ),
        child: Image.asset(item.imagePath, fit: BoxFit.contain),
      ),
    );
  }
}
