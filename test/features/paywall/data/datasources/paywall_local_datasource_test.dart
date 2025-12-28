import 'package:flutter_test/flutter_test.dart';
import 'package:plant_app/features/paywall/data/datasources/paywall_local_datasource.dart';
import 'package:plant_app/features/paywall/domain/entities/paywall_data.dart';
import 'package:plant_app/features/paywall/domain/entities/premium_feature.dart';
import 'package:plant_app/features/paywall/domain/entities/subscription_plan.dart';

void main() {
  late PaywallLocalDataSourceImpl dataSource;

  setUp(() {
    dataSource = PaywallLocalDataSourceImpl();
  });

  group('PaywallLocalDataSourceImpl', () {
    group('getPaywallData', () {
      test('should return paywall data', () async {
        // Act
        final result = await dataSource.getPaywallData();

        // Assert
        expect(result.isRight(), true);
        result.fold((failure) => fail('Should return Right'), (data) {
          expect(data, isA<PaywallData>());
        });
      });

      test('should return correct paywall data', () async {
        // Act
        final result = await dataSource.getPaywallData();

        // Assert
        result.fold((failure) => fail('Should return Right'), (data) {
          expect(data.title, 'PlantApp Premium');
          expect(data.subtitle, 'Access All Features');
          expect(data.ctaButtonText, 'Try free for 3 days');
        });
      });

      test('should return data with features', () async {
        // Act
        final result = await dataSource.getPaywallData();

        // Assert
        result.fold((failure) => fail('Should return Right'), (data) {
          expect(data.features, isA<List<PremiumFeature>>());
          expect(data.features.length, 2);
          expect(data.features[0].title, 'Unlimited');
          expect(data.features[0].description, 'Plant Identify');
          expect(data.features[1].title, 'Faster');
          expect(data.features[1].description, 'Process');
        });
      });

      test('should return data with subscription plans', () async {
        // Act
        final result = await dataSource.getPaywallData();

        // Assert
        result.fold((failure) => fail('Should return Right'), (data) {
          expect(data.plans, isA<List<SubscriptionPlan>>());
          expect(data.plans.length, 2);

          expect(data.plans[0].id, 'monthly');
          expect(data.plans[0].name, '1 Month');
          expect(data.plans[0].price, 2.99);
          expect(data.plans[0].period, 'month');
          expect(data.plans[0].isAutoRenewable, true);

          expect(data.plans[1].id, 'yearly');
          expect(data.plans[1].name, '1 Year');
          expect(data.plans[1].price, 529.99);
          expect(data.plans[1].period, 'year');
          expect(data.plans[1].trialDays, '3');
          expect(data.plans[1].discountPercentage, '50%');
        });
      });
    });
  });
}
