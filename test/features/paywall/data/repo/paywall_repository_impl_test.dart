import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:plant_app/core/error/failures.dart';
import 'package:plant_app/features/paywall/data/datasources/paywall_local_datasource.dart';
import 'package:plant_app/features/paywall/data/repo/paywall_repository_impl.dart';
import 'package:plant_app/features/paywall/domain/entities/paywall_data.dart';
import 'package:plant_app/features/paywall/domain/entities/premium_feature.dart';
import 'package:plant_app/features/paywall/domain/entities/subscription_plan.dart';

class MockPaywallLocalDataSource extends Mock
    implements PaywallLocalDataSource {}

void main() {
  late PaywallRepositoryImpl repository;
  late MockPaywallLocalDataSource mockLocalDataSource;

  setUp(() {
    mockLocalDataSource = MockPaywallLocalDataSource();
    repository = PaywallRepositoryImpl(mockLocalDataSource);
  });

  const testPaywallData = PaywallData(
    title: 'PlantApp Premium',
    subtitle: 'Access All Features',
    features: [
      PremiumFeature(icon: 'scan', title: 'Unlimited', description: 'Plant Identify'),
      PremiumFeature(icon: 'speed', title: 'Faster', description: 'Process'),
    ],
    plans: [
      SubscriptionPlan(
        id: 'monthly',
        name: '1 Month',
        price: 2.99,
        currency: '\$',
        period: 'month',
        isAutoRenewable: true,
      ),
      SubscriptionPlan(
        id: 'yearly',
        name: '1 Year',
        price: 529.99,
        currency: '\$',
        period: 'year',
        isAutoRenewable: true,
        trialDays: '3',
        discountPercentage: '50%',
      ),
    ],
    ctaButtonText: 'Try free for 3 days',
  );

  group('PaywallRepositoryImpl', () {
    group('getPaywallData', () {
      test(
        'should return paywall data when data source call is successful',
        () async {
          // Arrange
          when(
            () => mockLocalDataSource.getPaywallData(),
          ).thenAnswer((_) async => const Right(testPaywallData));

          // Act
          final result = await repository.getPaywallData();

          // Assert
          expect(result, const Right(testPaywallData));
          verify(() => mockLocalDataSource.getPaywallData()).called(1);
          verifyNoMoreInteractions(mockLocalDataSource);
        },
      );

      test(
        'should return DataSourceFailure when data source call fails',
        () async {
          // Arrange
          const failure = DataSourceFailure('Failed to load paywall data');
          when(
            () => mockLocalDataSource.getPaywallData(),
          ).thenAnswer((_) async => const Left(failure));

          // Act
          final result = await repository.getPaywallData();

          // Assert
          expect(result, const Left(failure));
          verify(() => mockLocalDataSource.getPaywallData()).called(1);
          verifyNoMoreInteractions(mockLocalDataSource);
        },
      );
    });
  });
}

