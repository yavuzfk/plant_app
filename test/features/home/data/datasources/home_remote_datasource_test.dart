import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:plant_app/core/error/failures.dart';
import 'package:plant_app/core/network/api_constants.dart';
import 'package:plant_app/core/network/api_service.dart';
import 'package:plant_app/features/home/data/datasources/home_remote_datasource.dart';
import 'package:plant_app/features/home/data/models/category_model.dart';
import 'package:plant_app/features/home/data/models/question_model.dart';

class MockApiService extends Mock implements ApiService {}

void main() {
  late HomeRemoteDataSourceImpl dataSource;
  late MockApiService mockApiService;

  setUp(() {
    mockApiService = MockApiService();
    dataSource = HomeRemoteDataSourceImpl(mockApiService);
  });

  group('HomeRemoteDataSourceImpl', () {
    group('getCategories', () {
      final testCategoriesJson = {
        'data': [
          {
            'id': 11,
            'name': 'fern',
            'title': 'Ferns',
            'rank': 0,
            'image': {
              'url': 'https://example.com/fern.png',
            },
          },
        ],
      };

      test('should return categories when API call is successful', () async {
        // Arrange
        final response = Response(
          requestOptions: RequestOptions(path: ApiConstants.categoriesUrl),
          data: testCategoriesJson,
          statusCode: 200,
        );

        when(
          () => mockApiService.get(ApiConstants.categoriesUrl),
        ).thenAnswer((_) async => Right(response));

        // Act
        final result = await dataSource.getCategories();

        // Assert
        expect(result.isRight(), true);
        result.fold(
          (failure) => fail('Should return Right'),
          (categories) {
            expect(categories, isA<List<CategoryModel>>());
            expect(categories.length, 1);
            expect(categories[0].title, 'Ferns');
          },
        );
        verify(() => mockApiService.get(ApiConstants.categoriesUrl)).called(1);
      });

      test('should return failure when API call fails', () async {
        // Arrange
        const failure = ServerFailure('Server error');
        when(
          () => mockApiService.get(ApiConstants.categoriesUrl),
        ).thenAnswer((_) async => const Left(failure));

        // Act
        final result = await dataSource.getCategories();

        // Assert
        expect(result, const Left(failure));
        verify(() => mockApiService.get(ApiConstants.categoriesUrl)).called(1);
      });

      test('should handle JSON parsing error gracefully', () async {
        // Arrange
        final response = Response(
          requestOptions: RequestOptions(path: ApiConstants.categoriesUrl),
          data: {'invalid': 'data'},
          statusCode: 200,
        );

        when(
          () => mockApiService.get(ApiConstants.categoriesUrl),
        ).thenAnswer((_) async => Right(response));

        // Act
        final result = await dataSource.getCategories();

        // Assert
        expect(result.isLeft(), true);
        result.fold(
          (failure) {
            expect(failure, isA<DataSourceFailure>());
            expect(failure.message, contains('Failed to parse categories'));
          },
          (categories) => fail('Should return Left'),
        );
      });
    });

    group('getQuestions', () {
      final testQuestionsJson = [
        {
          'id': 1,
          'title': 'How to identify plants?',
          'subtitle': 'Life Style',
          'image_uri': 'https://example.com/card1.png',
          'uri': 'https://plantapp.app/blog',
          'order': 1,
        },
      ];

      test('should return questions when API call is successful', () async {
        // Arrange
        final response = Response(
          requestOptions: RequestOptions(path: ApiConstants.questionsUrl),
          data: testQuestionsJson,
          statusCode: 200,
        );

        when(
          () => mockApiService.get(ApiConstants.questionsUrl),
        ).thenAnswer((_) async => Right(response));

        // Act
        final result = await dataSource.getQuestions();

        // Assert
        expect(result.isRight(), true);
        result.fold(
          (failure) => fail('Should return Right'),
          (questions) {
            expect(questions, isA<List<QuestionModel>>());
            expect(questions.length, 1);
            expect(questions[0].title, 'How to identify plants?');
          },
        );
        verify(() => mockApiService.get(ApiConstants.questionsUrl)).called(1);
      });

      test('should return failure when API call fails', () async {
        // Arrange
        const failure = NetworkFailure('No connection');
        when(
          () => mockApiService.get(ApiConstants.questionsUrl),
        ).thenAnswer((_) async => const Left(failure));

        // Act
        final result = await dataSource.getQuestions();

        // Assert
        expect(result, const Left(failure));
        verify(() => mockApiService.get(ApiConstants.questionsUrl)).called(1);
      });

      test('should handle JSON parsing error gracefully', () async {
        // Arrange
        final response = Response(
          requestOptions: RequestOptions(path: ApiConstants.questionsUrl),
          data: {'invalid': 'data'},
          statusCode: 200,
        );

        when(
          () => mockApiService.get(ApiConstants.questionsUrl),
        ).thenAnswer((_) async => Right(response));

        // Act
        final result = await dataSource.getQuestions();

        // Assert
        expect(result.isLeft(), true);
        result.fold(
          (failure) {
            expect(failure, isA<DataSourceFailure>());
            expect(failure.message, contains('Failed to parse questions'));
          },
          (questions) => fail('Should return Left'),
        );
      });
    });
  });
}

