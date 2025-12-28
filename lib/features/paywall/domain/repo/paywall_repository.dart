import 'package:dartz/dartz.dart';
import 'package:plant_app/core/error/failures.dart';
import 'package:plant_app/features/paywall/domain/entities/paywall_data.dart';

abstract class PaywallRepository {
  Future<Either<Failure, PaywallData>> getPaywallData();
}

