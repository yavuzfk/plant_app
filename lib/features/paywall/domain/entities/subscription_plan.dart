import 'package:freezed_annotation/freezed_annotation.dart';

part 'subscription_plan.freezed.dart';

@freezed
abstract class SubscriptionPlan with _$SubscriptionPlan {
  const factory SubscriptionPlan({
    required String id,
    required String name,
    required double price,
    required String currency,
    required String period,
    required bool isAutoRenewable,
    String? trialDays,
    String? discountPercentage,
  }) = _SubscriptionPlan;
}

