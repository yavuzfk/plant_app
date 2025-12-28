import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:plant_app/core/constants/app_images.dart';
import 'package:plant_app/core/error/failures.dart';
import 'package:plant_app/features/onboarding/data/datasources/onboarding_local_datasource.dart';
import 'package:plant_app/features/onboarding/data/repo/onboarding_repository_impl.dart';
import 'package:plant_app/features/onboarding/domain/entities/onboarding_item.dart';

class MockOnboardingLocalDataSource extends Mock
    implements OnboardingLocalDataSource {}

void main() {
  late OnboardingRepositoryImpl repository;
  late MockOnboardingLocalDataSource mockLocalDataSource;

  setUp(() {
    mockLocalDataSource = MockOnboardingLocalDataSource();
    repository = OnboardingRepositoryImpl(mockLocalDataSource);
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
    OnboardingItem(
      imagePath: AppImage.onboardingPlantCare.path,
      titlePrefix: 'Test ',
      titleHighlight: 'Care',
      description: '',
    ),
  ];

  group('OnboardingRepositoryImpl', () {
    group('getOnboardingItems', () {
      test(
        'should return onboarding items when data source call is successful',
        () async {
          // Arrange
          when(
            () => mockLocalDataSource.getOnboardingItems(),
          ).thenAnswer((_) async => Right(testOnboardingItems));

          // Act
          final result = await repository.getOnboardingItems();

          // Assert
          expect(result, Right(testOnboardingItems));
          verify(() => mockLocalDataSource.getOnboardingItems()).called(1);
          verifyNoMoreInteractions(mockLocalDataSource);
        },
      );

      test(
        'should return DataSourceFailure when data source call fails',
        () async {
          // Arrange
          const failure = DataSourceFailure('Failed to load data');
          when(
            () => mockLocalDataSource.getOnboardingItems(),
          ).thenAnswer((_) async => const Left(failure));

          // Act
          final result = await repository.getOnboardingItems();

          // Assert
          expect(result, const Left(failure));
          verify(() => mockLocalDataSource.getOnboardingItems()).called(1);
          verifyNoMoreInteractions(mockLocalDataSource);
        },
      );

      test('should return empty list when data source empty', () async {
        // Arrange
        when(
          () => mockLocalDataSource.getOnboardingItems(),
        ).thenAnswer((_) async => const Right(<OnboardingItem>[]));

        // Act
        final result = await repository.getOnboardingItems();

        // Assert
        expect(result.isRight(), true);
        result.fold(
          (failure) => fail('Should return Right'),
          (items) => expect(items.isEmpty, true),
        );
        verify(() => mockLocalDataSource.getOnboardingItems()).called(1);
      });
    });
  });
}
