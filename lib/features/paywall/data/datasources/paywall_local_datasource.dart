import 'package:dartz/dartz.dart';
import 'package:plant_app/core/error/failures.dart';
import 'package:plant_app/features/paywall/domain/entities/paywall_data.dart';
import 'package:plant_app/features/paywall/domain/entities/premium_feature.dart';
import 'package:plant_app/features/paywall/domain/entities/subscription_plan.dart';

abstract class PaywallLocalDataSource {
  Future<Either<Failure, PaywallData>> getPaywallData();
}

class PaywallLocalDataSourceImpl implements PaywallLocalDataSource {
  @override
  Future<Either<Failure, PaywallData>> getPaywallData() async {
    try {
      await Future.delayed(const Duration(milliseconds: 100));
      return Right(_paywallData);
    } catch (e) {
      //TODO: Do not use hard coded failure message, create proper Failure classes

      return const Left(DataSourceFailure('Failed to load paywall data'));
    }
  }

  static const PaywallData _paywallData = PaywallData(
    title: 'PlantApp Premium',
    subtitle: 'Access All Features',
    features: [
      PremiumFeature(
        icon: 'scan',
        title: 'Unlimited',
        description: 'Plant Identify',
      ),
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
    termsUrl: 'https://example.com/terms',
    privacyUrl: 'https://example.com/privacy',
  );
}
