import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:plant_app/core/error/failures.dart';

abstract class ApiService {
  Future<Either<Failure, Response>> get(String url);
  Future<Either<Failure, Response>> post(String url, {dynamic data});
  Future<Either<Failure, Response>> put(String url, {dynamic data});
  Future<Either<Failure, Response>> delete(String url);
}

class ApiServiceImpl implements ApiService {
  final Dio _dio;

  ApiServiceImpl(this._dio);

  @override
  Future<Either<Failure, Response>> get(String url) async {
    try {
      final response = await _dio.get(url);
      return _handleResponse(response);
    } on DioException catch (e) {
      return Left(_handleDioException(e));
    } catch (e) {
      return Left(DataSourceFailure('Unexpected error: $e'));
    }
  }

  @override
  Future<Either<Failure, Response>> post(String url, {dynamic data}) async {
    try {
      final response = await _dio.post(url, data: data);
      return _handleResponse(response);
    } on DioException catch (e) {
      return Left(_handleDioException(e));
    } catch (e) {
      return Left(DataSourceFailure('Unexpected error: $e'));
    }
  }

  @override
  Future<Either<Failure, Response>> put(String url, {dynamic data}) async {
    try {
      final response = await _dio.put(url, data: data);
      return _handleResponse(response);
    } on DioException catch (e) {
      return Left(_handleDioException(e));
    } catch (e) {
      return Left(DataSourceFailure('Unexpected error: $e'));
    }
  }

  @override
  Future<Either<Failure, Response>> delete(String url) async {
    try {
      final response = await _dio.delete(url);
      return _handleResponse(response);
    } on DioException catch (e) {
      return Left(_handleDioException(e));
    } catch (e) {
      return Left(DataSourceFailure('Unexpected error: $e'));
    }
  }

  Either<Failure, Response> _handleResponse(Response response) {
    if (response.statusCode != null &&
        response.statusCode! >= 200 &&
        response.statusCode! < 300) {
      return Right(response);
    } else {
      return Left(ServerFailure('Server error: ${response.statusCode}'));
    }
  }

  Failure _handleDioException(DioException exception) {
    switch (exception.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.sendTimeout:
        return const NetworkFailure('Connection timeout');

      case DioExceptionType.connectionError:
        return const NetworkFailure('No internet connection');

      case DioExceptionType.badResponse:
        final statusCode = exception.response?.statusCode;
        return ServerFailure('Server error: $statusCode');

      case DioExceptionType.cancel:
        return const DataSourceFailure('Request cancelled');

      default:
        return ServerFailure('Network error: ${exception.message}');
    }
  }
}
