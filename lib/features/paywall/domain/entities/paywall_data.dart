import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:plant_app/features/paywall/domain/entities/premium_feature.dart';
import 'package:plant_app/features/paywall/domain/entities/subscription_plan.dart';

part 'paywall_data.freezed.dart';

@freezed
abstract class PaywallData with _$PaywallData {
  const factory PaywallData({
    required String title,
    required String subtitle,
    required List<PremiumFeature> features,
    required List<SubscriptionPlan> plans,
    required String ctaButtonText,
    String? termsUrl,
    String? privacyUrl,
  }) = _PaywallData;
}

