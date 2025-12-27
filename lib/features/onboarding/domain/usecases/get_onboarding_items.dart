import 'package:dartz/dartz.dart';
import 'package:plant_app/core/error/failures.dart';
import 'package:plant_app/features/onboarding/domain/entities/onboarding_item.dart';
import 'package:plant_app/features/onboarding/domain/repo/onboarding_repository.dart';

class GetOnboardingItems {
  final OnboardingRepository _repository;

  GetOnboardingItems(this._repository);

  Future<Either<Failure, List<OnboardingItem>>> call() async {
    return await _repository.getOnboardingItems();
  }
}
