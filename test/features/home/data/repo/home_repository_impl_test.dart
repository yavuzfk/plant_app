import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:plant_app/core/error/failures.dart';
import 'package:plant_app/features/home/data/datasources/home_remote_datasource.dart';
import 'package:plant_app/features/home/data/models/category_model.dart';
import 'package:plant_app/features/home/data/models/image_model.dart';
import 'package:plant_app/features/home/data/models/question_model.dart';
import 'package:plant_app/features/home/data/repo/home_repository_impl.dart';

class MockHomeRemoteDataSource extends Mock implements HomeRemoteDataSource {}

void main() {
  late HomeRepositoryImpl repository;
  late MockHomeRemoteDataSource mockRemoteDataSource;

  setUp(() {
    mockRemoteDataSource = MockHomeRemoteDataSource();
    repository = HomeRepositoryImpl(mockRemoteDataSource);
  });

  const testImageModel = ImageModel(
    url: 'https://example.com/image.png',
  );

  final testCategoryModels = [
    const CategoryModel(
      id: 1,
      name: 'fern',
      title: 'Ferns',
      rank: 0,
      image: testImageModel,
    ),
  ];

  final testQuestionModels = [
    const QuestionModel(
      id: 1,
      title: 'How to identify plants?',
      subtitle: 'Life Style',
      imageUri: 'https://example.com/card.png',
      uri: 'https://plantapp.app/blog',
      order: 1,
    ),
  ];

  group('HomeRepositoryImpl', () {
    group('getCategories', () {
      test('should return categories when datasource call is successful',
          () async {
        // Arrange
        when(
          () => mockRemoteDataSource.getCategories(),
        ).thenAnswer((_) async => Right(testCategoryModels));

        // Act
        final result = await repository.getCategories();

        // Assert
        expect(result.isRight(), true);
        result.fold(
          (failure) => fail('Should return Right'),
          (categories) {
            expect(categories.length, 1);
            expect(categories[0].id, 1);
            expect(categories[0].title, 'Ferns');
          },
        );
        verify(() => mockRemoteDataSource.getCategories()).called(1);
      });

      test('should return failure when datasource call fails', () async {
        // Arrange
        const failure = ServerFailure('Server error');
        when(
          () => mockRemoteDataSource.getCategories(),
        ).thenAnswer((_) async => const Left(failure));

        // Act
        final result = await repository.getCategories();

        // Assert
        expect(result, const Left(failure));
        verify(() => mockRemoteDataSource.getCategories()).called(1);
      });
    });

    group('getQuestions', () {
      test('should return questions when datasource call is successful',
          () async {
        // Arrange
        when(
          () => mockRemoteDataSource.getQuestions(),
        ).thenAnswer((_) async => Right(testQuestionModels));

        // Act
        final result = await repository.getQuestions();

        // Assert
        expect(result.isRight(), true);
        result.fold(
          (failure) => fail('Should return Right'),
          (questions) {
            expect(questions.length, 1);
            expect(questions[0].id, 1);
            expect(questions[0].title, 'How to identify plants?');
          },
        );
        verify(() => mockRemoteDataSource.getQuestions()).called(1);
      });

      test('should return failure when datasource call fails', () async {
        // Arrange
        const failure = NetworkFailure('No connection');
        when(
          () => mockRemoteDataSource.getQuestions(),
        ).thenAnswer((_) async => const Left(failure));

        // Act
        final result = await repository.getQuestions();

        // Assert
        expect(result, const Left(failure));
        verify(() => mockRemoteDataSource.getQuestions()).called(1);
      });
    });
  });
}

