import 'package:dartz/dartz.dart';
import 'package:plant_app/core/error/failures.dart';
import 'package:plant_app/features/paywall/domain/entities/paywall_data.dart';
import 'package:plant_app/features/paywall/domain/repo/paywall_repository.dart';

class GetPaywallData {
  final PaywallRepository _repository;

  GetPaywallData(this._repository);

  Future<Either<Failure, PaywallData>> call() async {
    return await _repository.getPaywallData();
  }
}

