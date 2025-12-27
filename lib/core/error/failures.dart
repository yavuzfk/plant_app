import 'package:equatable/equatable.dart';

/// Base class for all failures
/// Failures represent errors in the domain layer
abstract class Failure extends Equatable {
  final String message;

  const Failure(this.message);

  @override
  List<Object?> get props => [message];
}

/// Failure when data source operations fail
class DataSourceFailure extends Failure {
  const DataSourceFailure([super.message = 'Data source error occurred']);
}

/// Failure when cache operations fail
class CacheFailure extends Failure {
  const CacheFailure([super.message = 'Cache error occurred']);
}

/// Failure when server operations fail
class ServerFailure extends Failure {
  const ServerFailure([super.message = 'Server error occurred']);
}

/// Failure when network connection fails
class NetworkFailure extends Failure {
  const NetworkFailure([super.message = 'Network connection failed']);
}
