import 'package:freezed_annotation/freezed_annotation.dart';

part 'premium_feature.freezed.dart';

@freezed
abstract class PremiumFeature with _$PremiumFeature {
  const factory PremiumFeature({
    required String icon,
    required String title,
    required String description,
  }) = _PremiumFeature;
}

