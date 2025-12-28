import 'package:dartz/dartz.dart';
import 'package:plant_app/core/error/failures.dart';
import 'package:plant_app/features/home/domain/entities/category.dart';
import 'package:plant_app/features/home/domain/repo/home_repository.dart';

class GetCategories {
  final HomeRepository _repository;

  GetCategories(this._repository);

  Future<Either<Failure, List<Category>>> call() async {
    return await _repository.getCategories();
  }
}

