import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:plant_app/core/error/failures.dart';
import 'package:plant_app/core/network/api_constants.dart';
import 'package:plant_app/core/network/api_service.dart';
import 'package:plant_app/features/home/data/models/categories_response.dart';
import 'package:plant_app/features/home/data/models/category_model.dart';
import 'package:plant_app/features/home/data/models/question_model.dart';

abstract class HomeRemoteDataSource {
  Future<Either<Failure, List<CategoryModel>>> getCategories();
  Future<Either<Failure, List<QuestionModel>>> getQuestions();
}

class HomeRemoteDataSourceImpl implements HomeRemoteDataSource {
  final ApiService _apiService;

  HomeRemoteDataSourceImpl(this._apiService);

  @override
  Future<Either<Failure, List<CategoryModel>>> getCategories() async {
    final result = await _apiService.get(ApiConstants.categoriesUrl);

    return result.fold((failure) => Left(failure), (response) {
      try {
        // Parse response data (handle both String and Map)
        final dynamic responseData = response.data is String
            ? jsonDecode(response.data as String)
            : response.data;

        final Map<String, dynamic> responseMap =
            responseData as Map<String, dynamic>;

        final categoriesResponse = CategoriesResponse.fromJson(responseMap);
        return Right(categoriesResponse.data);
      } catch (e, stackTrace) {
        print('❌ Parse Error: $e');
        print('❌ Stack Trace: $stackTrace');
        return Left(DataSourceFailure('Failed to parse categories: $e'));
      }
    });
  }

  @override
  Future<Either<Failure, List<QuestionModel>>> getQuestions() async {
    final result = await _apiService.get(ApiConstants.questionsUrl);

    return result.fold((failure) => Left(failure), (response) {
      try {
        // Parse response data (handle both String and List)
        final dynamic responseData = response.data is String
            ? jsonDecode(response.data as String)
            : response.data;

        final List<dynamic> data = responseData as List<dynamic>;
        final questions = data
            .map((json) => QuestionModel.fromJson(json as Map<String, dynamic>))
            .toList();
        return Right(questions);
      } catch (e) {
        return Left(DataSourceFailure('Failed to parse questions: $e'));
      }
    });
  }
}
