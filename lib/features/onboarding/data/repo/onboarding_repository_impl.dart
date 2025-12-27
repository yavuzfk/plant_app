import 'package:dartz/dartz.dart';
import 'package:plant_app/core/error/failures.dart';
import 'package:plant_app/features/onboarding/data/datasources/onboarding_local_datasource.dart';
import 'package:plant_app/features/onboarding/domain/entities/onboarding_item.dart';
import 'package:plant_app/features/onboarding/domain/repo/onboarding_repository.dart';

class OnboardingRepositoryImpl implements OnboardingRepository {
  final OnboardingLocalDataSource _localDataSource;

  OnboardingRepositoryImpl(this._localDataSource);

  @override
  Future<Either<Failure, List<OnboardingItem>>> getOnboardingItems() async {
    return await _localDataSource.getOnboardingItems();
  }
}
