import 'package:dartz/dartz.dart';
import 'package:plant_app/core/error/failures.dart';
import 'package:plant_app/features/paywall/data/datasources/paywall_local_datasource.dart';
import 'package:plant_app/features/paywall/domain/entities/paywall_data.dart';
import 'package:plant_app/features/paywall/domain/repo/paywall_repository.dart';

class PaywallRepositoryImpl implements PaywallRepository {
  final PaywallLocalDataSource _localDataSource;

  PaywallRepositoryImpl(this._localDataSource);

  @override
  Future<Either<Failure, PaywallData>> getPaywallData() async {
    return await _localDataSource.getPaywallData();
  }
}

