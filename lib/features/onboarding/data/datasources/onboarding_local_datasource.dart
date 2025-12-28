import 'package:dartz/dartz.dart';
import 'package:plant_app/core/constants/app_images.dart';
import 'package:plant_app/core/error/failures.dart';
import 'package:plant_app/features/onboarding/domain/entities/onboarding_item.dart';

abstract class OnboardingLocalDataSource {
  Future<Either<Failure, List<OnboardingItem>>> getOnboardingItems();
}

class OnboardingLocalDataSourceImpl implements OnboardingLocalDataSource {
  @override
  Future<Either<Failure, List<OnboardingItem>>> getOnboardingItems() async {
    try {
      await Future.delayed(const Duration(milliseconds: 100));
      return Right(_onboardingData);
    } catch (e) {
      return const Left(DataSourceFailure('Failed to load onboarding data'));
      //TODO: Do not use hard coded failure message, create proper Failure classes
    }
  }

  static final List<OnboardingItem> _onboardingData = [
    OnboardingItem(
      imagePath: AppImage.welcomePlant.path,
      titlePrefix: 'Welcome to ',
      titleHighlight: 'PlantApp',
      description: 'Identify more than 3000+ plants and 88% accuracy.',
      isWelcomePage: true,
    ),
    OnboardingItem(
      imagePath: AppImage.onboardingPlantScan.path,
      titlePrefix: 'Take a photo to ',
      titleHighlight: 'identify the plant!',
      description: '',
    ),
    OnboardingItem(
      imagePath: AppImage.onboardingPlantCare.path,
      titlePrefix: 'Get plant ',
      titleHighlight: 'care guides',
      description: '',
    ),
  ];
}
