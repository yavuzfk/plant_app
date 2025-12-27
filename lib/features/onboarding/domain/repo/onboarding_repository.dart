import 'package:dartz/dartz.dart';
import 'package:plant_app/core/error/failures.dart';
import 'package:plant_app/features/onboarding/domain/entities/onboarding_item.dart';

abstract class OnboardingRepository {
  Future<Either<Failure, List<OnboardingItem>>> getOnboardingItems();
}
