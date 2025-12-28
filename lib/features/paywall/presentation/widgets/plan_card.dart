import 'package:flutter/material.dart';
import 'package:plant_app/core/constants/app_constants.dart';
import 'package:plant_app/core/theme/app_colors.dart';
import 'package:plant_app/features/paywall/domain/entities/subscription_plan.dart';

class PlanCard extends StatelessWidget {
  final SubscriptionPlan plan;
  final bool isSelected;
  final VoidCallback onTap;

  const PlanCard({
    super.key,
    required this.plan,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppConstants.paywallPlanPaddingHorizontal,
              vertical: AppConstants.paywallPlanPaddingVertical,
            ),
            decoration: BoxDecoration(
              color: AppColors.paywallCardBackground,
              borderRadius: BorderRadius.circular(
                AppConstants.paywallBorderRadius,
              ),
              border: Border.all(
                color: isSelected
                    ? AppColors.primaryGreen
                    : AppColors.paywallCardBorder,
                width: isSelected
                    ? AppConstants.borderWidthMedium
                    : AppConstants.borderWidthThin,
              ),
            ),
            child: Row(
              children: [
                // Radio Button
                Container(
                  width: AppConstants.paywallRadioButtonSize,
                  height: AppConstants.paywallRadioButtonSize,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isSelected
                          ? AppColors.primaryGreen
                          : AppColors.paywallCardBorder,
                      width: AppConstants.borderWidthMedium,
                    ),
                  ),
                  child: isSelected
                      ? Center(
                          child: Container(
                            width: AppConstants.paywallRadioButtonInnerSize,
                            height: AppConstants.paywallRadioButtonInnerSize,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColors.primaryGreen,
                            ),
                          ),
                        )
                      : null,
                ),
                const SizedBox(width: AppConstants.spacingDefault),

                // Plan Details
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        plan.name,
                        style: const TextStyle(
                          fontSize: AppConstants.fontSizeMedium,
                          fontWeight: FontWeight.w600,
                          color: AppColors.backgroundLight,
                        ),
                      ),
                      const SizedBox(height: AppConstants.spacingSmall),
                      Text(
                        '${plan.currency}${plan.price.toStringAsFixed(2)}/${plan.period}, ${plan.isAutoRenewable ? 'auto renewable' : 'one-time'}',
                        style: const TextStyle(
                          fontSize: AppConstants.fontSizeRegular,
                          color: AppColors.backgroundLight,
                        ),
                      ),
                      if (plan.trialDays != null) ...[
                        const SizedBox(height: AppConstants.spacingSmall),
                        Text(
                          'First ${plan.trialDays} days free, then ${plan.currency}${plan.price.toStringAsFixed(2)}/${plan.period}',
                          style: const TextStyle(
                            fontSize: AppConstants.fontSizeExtraSmall,
                            color: AppColors.backgroundLight,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Discount Badge - positioned at top right
          if (plan.discountPercentage != null)
            Positioned(
              top: -AppConstants.spacingMedium,
              right: AppConstants.spacingLarge,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppConstants.paywallBadgePaddingHorizontal,
                  vertical: AppConstants.paywallBadgePaddingVertical,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primaryGreen,
                  borderRadius: BorderRadius.circular(
                    AppConstants.paywallBadgeBorderRadius,
                  ),
                ),
                child: Text(
                  'Save ${plan.discountPercentage}',
                  style: const TextStyle(
                    fontSize: AppConstants.fontSizeRegular,
                    fontWeight: FontWeight.w600,
                    color: AppColors.backgroundLight,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
