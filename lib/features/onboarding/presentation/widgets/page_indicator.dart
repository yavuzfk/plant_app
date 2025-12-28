import 'package:flutter/material.dart';
import 'package:plant_app/core/constants/app_constants.dart';
import 'package:plant_app/core/theme/app_colors.dart';

class PageIndicator extends StatelessWidget {
  final int currentIndex;
  final int itemCount;

  const PageIndicator({
    super.key,
    required this.currentIndex,
    required this.itemCount,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        itemCount,
        (index) => _IndicatorDot(
          isActive: index == currentIndex,
        ),
      ),
    );
  }
}

class _IndicatorDot extends StatelessWidget {
  final bool isActive;

  const _IndicatorDot({required this.isActive});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: AppConstants.pageTransitionDuration,
      margin: const EdgeInsets.symmetric(
        horizontal: AppConstants.indicatorDotSpacing,
      ),
      height: AppConstants.indicatorDotSize,
      width: AppConstants.indicatorDotSize,
      decoration: BoxDecoration(
        color: isActive
            ? AppColors.textMain
            : AppColors.textMain.withValues(
                alpha: AppConstants.indicatorDotOpacity,
              ),
        shape: BoxShape.circle,
      ),
    );
  }
}

