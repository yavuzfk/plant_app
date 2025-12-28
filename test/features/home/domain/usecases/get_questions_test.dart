import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:plant_app/core/error/failures.dart';
import 'package:plant_app/features/home/domain/entities/question.dart';
import 'package:plant_app/features/home/domain/repo/home_repository.dart';
import 'package:plant_app/features/home/domain/usecases/get_questions.dart';

class MockHomeRepository extends Mock implements HomeRepository {}

void main() {
  late GetQuestions useCase;
  late MockHomeRepository mockRepository;

  setUp(() {
    mockRepository = MockHomeRepository();
    useCase = GetQuestions(mockRepository);
  });

  final testQuestions = [
    const Question(
      id: 1,
      title: 'How to identify plants?',
      subtitle: 'Life Style',
      imageUri: 'https://example.com/card1.png',
      uri: 'https://plantapp.app/blog/identifying-plant',
      order: 1,
    ),
    const Question(
      id: 2,
      title: 'Differences Between Species and Varieties?',
      subtitle: 'Plant Identify',
      imageUri: 'https://example.com/card2.png',
      uri: 'https://plantapp.app/blog/differences',
      order: 2,
    ),
  ];

  group('GetQuestions', () {
    test('should return questions from repository on success', () async {
      // Arrange
      when(
        () => mockRepository.getQuestions(),
      ).thenAnswer((_) async => Right(testQuestions));

      // Act
      final result = await useCase();

      // Assert
      expect(result, Right(testQuestions));
      verify(() => mockRepository.getQuestions()).called(1);
      verifyNoMoreInteractions(mockRepository);
    });

    test('should return failure from repository on error', () async {
      // Arrange
      const failure = ServerFailure('Failed to load questions');
      when(
        () => mockRepository.getQuestions(),
      ).thenAnswer((_) async => const Left(failure));

      // Act
      final result = await useCase();

      // Assert
      expect(result, const Left(failure));
      verify(() => mockRepository.getQuestions()).called(1);
      verifyNoMoreInteractions(mockRepository);
    });

    test('should return network failure when no connection', () async {
      // Arrange
      const failure = NetworkFailure('No internet connection');
      when(
        () => mockRepository.getQuestions(),
      ).thenAnswer((_) async => const Left(failure));

      // Act
      final result = await useCase();

      // Assert
      expect(result, const Left(failure));
      verify(() => mockRepository.getQuestions()).called(1);
    });
  });
}

