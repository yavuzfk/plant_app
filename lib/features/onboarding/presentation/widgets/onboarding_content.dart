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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: AppConstants.onboardingTopSpacing),
            _buildTitle(),
            if (item.description.isNotEmpty) ...[
              const SizedBox(height: AppConstants.spacingDefault),
              _buildDescription(),
            ],
            _buildImage(size),
          ],
        ),
      ),
    );
  }

  Widget _buildTitle() {
    return RichText(
      textAlign: TextAlign.start,
      text: TextSpan(
        style: const TextStyle(
          fontSize: AppConstants.fontSizeOnboardingTitle,
          fontWeight: FontWeight.w600,
          color: AppColors.textMain,
          height: AppConstants.lineHeightCompact,
          letterSpacing: AppConstants.letterSpacingTight,
        ),
        children: [
          TextSpan(text: item.titlePrefix),
          TextSpan(
            text: item.titleHighlight,
            style: const TextStyle(fontWeight: FontWeight.w800),
          ),
        ],
      ),
    );
  }

  Widget _buildDescription() {
    return Text(
      item.description,
      textAlign: TextAlign.start,
      style: const TextStyle(
        fontSize: AppConstants.fontSizeSubtitle,
        color: AppColors.textSecondary,
        height: AppConstants.lineHeightMedium,
        letterSpacing: AppConstants.letterSpacingLoose,
      ),
    );
  }

  Widget _buildImage(Size size) {
    return Expanded(
      child: Center(child: Image.asset(item.imagePath, fit: BoxFit.contain)),
    );
  }
}
