import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:plant_app/core/constants/app_images.dart';
import 'package:plant_app/core/error/failures.dart';
import 'package:plant_app/features/onboarding/domain/entities/onboarding_item.dart';
import 'package:plant_app/features/onboarding/domain/repo/onboarding_repository.dart';
import 'package:plant_app/features/onboarding/domain/usecases/get_onboarding_items.dart';

class MockOnboardingRepository extends Mock implements OnboardingRepository {}

void main() {
  late GetOnboardingItems useCase;
  late MockOnboardingRepository mockRepository;

  setUp(() {
    mockRepository = MockOnboardingRepository();
    useCase = GetOnboardingItems(mockRepository);
  });

  final testOnboardingItems = [
    OnboardingItem(
      imagePath: AppImage.welcomePlant.path,
      titlePrefix: 'Welcome to ',
      titleHighlight: 'PlantApp',
      description: 'Test description',
      isWelcomePage: true,
    ),
    OnboardingItem(
      imagePath: AppImage.onboardingPlantScan.path,
      titlePrefix: 'Test ',
      titleHighlight: 'Scan',
      description: '',
    ),
  ];

  group('GetOnboardingItems', () {
    test('should return onboarding items from repository on success', () async {
      // Arrange
      when(
        () => mockRepository.getOnboardingItems(),
      ).thenAnswer((_) async => Right(testOnboardingItems));

      // Act
      final result = await useCase();

      // Assert
      expect(result, Right(testOnboardingItems));
      verify(() => mockRepository.getOnboardingItems()).called(1);
      verifyNoMoreInteractions(mockRepository);
    });

    test('should return failure from repository on error', () async {
      // Arrange
      const failure = DataSourceFailure('Failed to load');
      when(
        () => mockRepository.getOnboardingItems(),
      ).thenAnswer((_) async => const Left(failure));

      // Act
      final result = await useCase();

      // Assert
      expect(result, const Left(failure));
      verify(() => mockRepository.getOnboardingItems()).called(1);
      verifyNoMoreInteractions(mockRepository);
    });
  });
}
