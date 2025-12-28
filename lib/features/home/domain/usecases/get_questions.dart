import 'package:dartz/dartz.dart';
import 'package:plant_app/core/error/failures.dart';
import 'package:plant_app/features/home/domain/entities/question.dart';
import 'package:plant_app/features/home/domain/repo/home_repository.dart';

class GetQuestions {
  final HomeRepository _repository;

  GetQuestions(this._repository);

  Future<Either<Failure, List<Question>>> call() async {
    return await _repository.getQuestions();
  }
}

