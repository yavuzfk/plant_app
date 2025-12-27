import 'package:flutter/material.dart';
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
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          children: [
            const SizedBox(height: 60),
            // Title at top
            _buildTitle(),
            if (item.description.isNotEmpty) ...[
              const SizedBox(height: 12),
              _buildDescription(),
            ],
            const Spacer(),
            // Image in center/bottom - larger
            _buildImage(size),
            const SizedBox(height: 40),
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
          fontSize: 32,
          fontWeight: FontWeight.w800,
          color: AppColors.textMain,
          height: 1.2,
          letterSpacing: -0.5,
        ),
        children: [
          TextSpan(text: item.titlePrefix),
          TextSpan(
            text: item.titleHighlight,
            style: const TextStyle(
              decoration: TextDecoration.underline,
              decorationColor: AppColors.textMain,
              decorationThickness: 2.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDescription() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Text(
        item.description,
        textAlign: TextAlign.center,
        style: const TextStyle(
          fontSize: 17,
          color: AppColors.textSecondary,
          height: 1.4,
          letterSpacing: 0.1,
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
