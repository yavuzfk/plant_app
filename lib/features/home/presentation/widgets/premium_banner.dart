import 'package:flutter/material.dart';
import 'package:plant_app/core/constants/app_constants.dart';
import 'package:plant_app/core/constants/app_images.dart';

class PremiumBanner extends StatelessWidget {
  final VoidCallback? onTap;

  const PremiumBanner({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(
          horizontal: AppConstants.defaultPadding,
        ),
        height: AppConstants.homePremiumBannerHeight,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppConstants.paywallBorderRadius),
          image: DecorationImage(
            image: AppImage.homePremiumBox.assetImage,
            fit: BoxFit.fill,
          ),
        ),
      ),
    );
  }
}
