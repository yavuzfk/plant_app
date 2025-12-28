import 'package:flutter/material.dart';
import 'package:plant_app/core/constants/app_constants.dart';
import 'package:plant_app/core/theme/app_colors.dart';
import 'package:plant_app/features/paywall/domain/entities/premium_feature.dart';

class FeatureCard extends StatelessWidget {
  final PremiumFeature feature;

  const FeatureCard({super.key, required this.feature});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppConstants.paywallFeatureCardWidth,
      padding: const EdgeInsets.all(AppConstants.spacingLarge),
      decoration: BoxDecoration(
        color: AppColors.paywallCardBackground,
        borderRadius: BorderRadius.circular(AppConstants.paywallBorderRadius),
        border: Border.all(
          color: AppColors.paywallCardBorder,
          width: AppConstants.borderWidthThin,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Icon at top
          _buildIcon(),
          const SizedBox(height: AppConstants.spacingDefault),

          // Text below
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                feature.title,
                style: const TextStyle(
                  fontSize: AppConstants.fontSizeMedium,
                  fontWeight: FontWeight.w600,
                  color: AppColors.backgroundLight,
                ),
              ),
              const SizedBox(height: AppConstants.spacingSmall),
              Text(
                feature.description,
                style: const TextStyle(
                  fontSize: AppConstants.fontSizeExtraSmall,
                  color: AppColors.backgroundLight,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildIcon() {
    // Map icon names to actual icons
    IconData iconData;
    switch (feature.icon.toLowerCase()) {
      case 'scan':
        iconData = Icons.qr_code_scanner;
        break;
      case 'speed':
        iconData = Icons.speed;
        break;
      default:
        iconData = Icons.star;
    }

    return Container(
      width: AppConstants.paywallIconSize,
      height: AppConstants.paywallIconSize,
      decoration: const BoxDecoration(
        color: AppColors.paywallCardBorder,
        shape: BoxShape.circle,
      ),
      child: Icon(
        iconData,
        color: AppColors.backgroundLight,
        size: AppConstants.paywallFeatureIconSize,
      ),
    );
  }
}
