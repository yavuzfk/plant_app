import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:plant_app/core/constants/app_constants.dart';
import 'package:plant_app/core/theme/app_colors.dart';
import 'package:plant_app/features/home/domain/entities/category.dart';

class CategoryCard extends StatelessWidget {
  final Category category;
  final VoidCallback? onTap;

  const CategoryCard({super.key, required this.category, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.backgroundGrey,
          borderRadius: BorderRadius.circular(AppConstants.defaultBorderRadius),
        ),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final cardWidth = constraints.maxWidth;

            final imageSize =
                cardWidth * AppConstants.homeCategoryImageSizeRatio;

            return ClipRRect(
              borderRadius: BorderRadius.circular(
                AppConstants.defaultBorderRadius,
              ),
              child: Stack(
                children: [
                  Positioned(
                    bottom: AppConstants.homeCategoryImageOverflow,
                    right: AppConstants.homeCategoryImageOverflow,
                    child: CachedNetworkImage(
                      imageUrl: category.imageUrl,
                      width: imageSize,
                      height: imageSize,
                      fit: BoxFit.contain,
                      placeholder: (context, url) => SizedBox(
                        width: imageSize,
                        height: imageSize,
                        child: const Center(
                          child: CircularProgressIndicator(
                            strokeWidth: AppConstants.elevationLow,
                            color: AppColors.primaryGreen,
                          ),
                        ),
                      ),
                      errorWidget: (context, url, error) => SizedBox(
                        width: imageSize,
                        height: imageSize,
                        child: Icon(
                          Icons.image_not_supported_outlined,
                          color: AppColors.textSecondary,
                          size: AppConstants.iconSizeError,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      padding: const EdgeInsets.all(AppConstants.spacingLarge),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            AppColors.backgroundGrey.withOpacity(
                              AppConstants.opacityHigh,
                            ),
                            AppColors.backgroundGrey.withOpacity(
                              AppConstants.opacityTransparent,
                            ),
                          ],
                        ),
                      ),
                      child: Text(
                        category.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.start,
                        style: const TextStyle(
                          fontSize: AppConstants.fontSizeMedium,
                          fontWeight: FontWeight.w500,
                          color: AppColors.textMain,
                          height: AppConstants.lineHeightCompact,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
