import 'package:flutter_test/flutter_test.dart';
import 'package:plant_app/core/constants/app_images.dart';
import 'package:plant_app/features/onboarding/data/datasources/onboarding_local_datasource.dart';
import 'package:plant_app/features/onboarding/domain/entities/onboarding_item.dart';

void main() {
  late OnboardingLocalDataSourceImpl dataSource;

  setUp(() {
    dataSource = OnboardingLocalDataSourceImpl();
  });

  group('OnboardingLocalDataSourceImpl', () {
    group('getOnboardingItems', () {
      test('should return onboarding items', () async {
        // Act
        final result = await dataSource.getOnboardingItems();

        // Assert
        expect(result.isRight(), true);
        result.fold((failure) => fail('Should return Right'), (items) {
          expect(items, isA<List<OnboardingItem>>());
          expect(items.length, 3);
        });
      });

      test('should return items with correct structure', () async {
        // Act
        final result = await dataSource.getOnboardingItems();

        // Assert
        result.fold((failure) => fail('Should return Right'), (items) {
          expect(items[0].imagePath, AppImage.welcomePlant.path);
          expect(items[0].titlePrefix, 'Welcome to ');
          expect(items[0].titleHighlight, 'PlantApp');
          expect(items[0].description.isNotEmpty, true);
          expect(items[0].isWelcomePage, true);

          expect(items[1].imagePath, AppImage.onboardingPlantScan.path);
          expect(items[1].titlePrefix, 'Take a photo to ');
          expect(items[1].titleHighlight, 'identify the plant!');
          expect(items[1].isWelcomePage, false);

          expect(items[2].imagePath, AppImage.onboardingPlantCare.path);
          expect(items[2].titlePrefix, 'Get plant ');
          expect(items[2].titleHighlight, 'care guides');
          expect(items[2].isWelcomePage, false);
        });
      });
    });
  });
}
