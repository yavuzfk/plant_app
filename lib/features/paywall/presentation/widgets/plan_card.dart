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
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        decoration: BoxDecoration(
          color: AppColors.paywallCardBackground,
          borderRadius: BorderRadius.circular(AppConstants.paywallBorderRadius),
          border: Border.all(
            color: isSelected
                ? AppColors.primaryGreen
                : AppColors.paywallCardBorder,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            // Radio Button
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected
                      ? AppColors.primaryGreen
                      : AppColors.paywallCardBorder,
                  width: 2,
                ),
              ),
              child: isSelected
                  ? Center(
                      child: Container(
                        width: 10,
                        height: 10,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.primaryGreen,
                        ),
                      ),
                    )
                  : null,
            ),
            const SizedBox(width: 12),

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
                  const SizedBox(height: 4),
                  Text(
                    '${plan.currency}${plan.price.toStringAsFixed(2)}/${plan.period}, ${plan.isAutoRenewable ? 'auto renewable' : 'one-time'}',
                    style: const TextStyle(
                      fontSize: AppConstants.fontSizeRegular,
                      color: AppColors.backgroundLight,
                    ),
                  ),
                  if (plan.trialDays != null) ...[
                    const SizedBox(height: 4),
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

            // Discount Badge
            if (plan.discountPercentage != null)
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primaryGreen,
                  borderRadius: BorderRadius.circular(20),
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
          ],
        ),
      ),
    );
  }
}
