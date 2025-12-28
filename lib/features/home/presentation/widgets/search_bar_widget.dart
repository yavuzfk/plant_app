import 'package:flutter/material.dart';
import 'package:plant_app/core/constants/app_constants.dart';
import 'package:plant_app/core/constants/app_images.dart';
import 'package:plant_app/core/theme/app_colors.dart';

class SearchBarWidget extends StatelessWidget {
  final VoidCallback? onTap;

  const SearchBarWidget({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: AppConstants.homeSearchBarHeight,
        margin: const EdgeInsets.symmetric(
          horizontal: AppConstants.defaultPadding,
        ),
        decoration: BoxDecoration(
          color: AppColors.backgroundGreyLight,
          borderRadius: BorderRadius.circular(AppConstants.defaultBorderRadius),
          image: DecorationImage(
            image: AppImage.homeSearchBackground.assetImage,
            fit: BoxFit.cover,
            alignment: Alignment.center,
          ),
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: AppConstants.spacingLarge,
        ),
        child: Row(
          children: [
            Icon(
              Icons.search,
              color: AppColors.textSecondary,
              size: AppConstants.iconSizeSmall,
            ),
            const SizedBox(width: AppConstants.spacingDefault),
            Text(
              'Search for plants',
              style: TextStyle(
                fontSize: AppConstants.fontSizeSearch,
                fontWeight: FontWeight.w400,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
