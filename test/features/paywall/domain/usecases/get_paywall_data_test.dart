import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:plant_app/core/error/failures.dart';
import 'package:plant_app/features/paywall/domain/entities/paywall_data.dart';
import 'package:plant_app/features/paywall/domain/entities/premium_feature.dart';
import 'package:plant_app/features/paywall/domain/entities/subscription_plan.dart';
import 'package:plant_app/features/paywall/domain/repo/paywall_repository.dart';
import 'package:plant_app/features/paywall/domain/usecases/get_paywall_data.dart';

class MockPaywallRepository extends Mock implements PaywallRepository {}

void main() {
  late GetPaywallData useCase;
  late MockPaywallRepository mockRepository;

  setUp(() {
    mockRepository = MockPaywallRepository();
    useCase = GetPaywallData(mockRepository);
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
    ],
    ctaButtonText: 'Try free for 3 days',
  );

  group('GetPaywallData', () {
    test('should return paywall data from repository on success', () async {
      // Arrange
      when(
        () => mockRepository.getPaywallData(),
      ).thenAnswer((_) async => const Right(testPaywallData));

      // Act
      final result = await useCase();

      // Assert
      expect(result, const Right(testPaywallData));
      verify(() => mockRepository.getPaywallData()).called(1);
      verifyNoMoreInteractions(mockRepository);
    });

    test('should return failure from repository on error', () async {
      // Arrange
      const failure = DataSourceFailure('Failed to load');
      when(
        () => mockRepository.getPaywallData(),
      ).thenAnswer((_) async => const Left(failure));

      // Act
      final result = await useCase();

      // Assert
      expect(result, const Left(failure));
      verify(() => mockRepository.getPaywallData()).called(1);
      verifyNoMoreInteractions(mockRepository);
    });
  });
}

