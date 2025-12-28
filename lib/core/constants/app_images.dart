import 'package:flutter/widgets.dart';

/// Asset image paths enum for type-safe image management
enum AppImage {
  // Onboarding
  welcomePlant,
  onboardingPlantScan,
  onboardingPlantCare,

  // Home
  homePremiumBox,
  homeSearchBackground,

  // Paywall
  paywallPlant,
}

/// Extension for AppImage enum to provide asset paths and widgets
extension AppImageExtension on AppImage {
  /// Returns the asset path for the image
  String get path {
    const basePath = 'assets/images';
    switch (this) {
      // Onboarding
      case AppImage.welcomePlant:
        return '$basePath/onboarding/welcome_plant.png';
      case AppImage.onboardingPlantScan:
        return '$basePath/onboarding/onboarding_plant_scan.png';
      case AppImage.onboardingPlantCare:
        return '$basePath/onboarding/onboarding_plant_care.png';

      // Home
      case AppImage.homePremiumBox:
        return '$basePath/home/home_premium_box.png';
      case AppImage.homeSearchBackground:
        return '$basePath/home/home_search_background.png';

      // Paywall
      case AppImage.paywallPlant:
        return '$basePath/paywall/paywall_plant.png';
    }
  }

  /// Returns an Image widget with the asset
  Image image({
    BoxFit? fit,
    double? width,
    double? height,
    Color? color,
    BlendMode? colorBlendMode,
    AlignmentGeometry alignment = Alignment.center,
  }) {
    return Image.asset(
      path,
      fit: fit,
      width: width,
      height: height,
      color: color,
      colorBlendMode: colorBlendMode,
      alignment: alignment,
    );
  }

  /// Returns an AssetImage for use in DecorationImage
  AssetImage get assetImage => AssetImage(path);
}
