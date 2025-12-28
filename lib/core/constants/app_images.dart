import 'package:flutter/widgets.dart';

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

extension AppImageExtension on AppImage {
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

  AssetImage get assetImage => AssetImage(path);
}
