import 'package:flutter/material.dart';
import 'package:plant_app/core/constants/app_constants.dart';
import 'package:plant_app/core/theme/app_colors.dart';

class ErrorStateWidget extends StatelessWidget {
  final String? errorMessage;
  final VoidCallback onRetry;

  const ErrorStateWidget({
    super.key,
    this.errorMessage,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.error_outline,
            size: AppConstants.iconSizeErrorLarge,
            color: AppColors.errorColor,
          ),
          const SizedBox(height: AppConstants.spacingLarge),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppConstants.paywallIconSize,
            ),
            child: Text(
              errorMessage ?? 'An error occurred',
              style: const TextStyle(
                fontSize: AppConstants.fontSizeMedium,
                color: AppColors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: AppConstants.spacingSection),
          ElevatedButton(
            onPressed: onRetry,
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }
}

