import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:plant_app/core/error/failures.dart';
import 'package:plant_app/features/home/domain/entities/category.dart';
import 'package:plant_app/features/home/domain/repo/home_repository.dart';
import 'package:plant_app/features/home/domain/usecases/get_categories.dart';

class MockHomeRepository extends Mock implements HomeRepository {}

void main() {
  late GetCategories useCase;
  late MockHomeRepository mockRepository;

  setUp(() {
    mockRepository = MockHomeRepository();
    useCase = GetCategories(mockRepository);
  });

  final testCategories = [
    const Category(
      id: 1,
      name: 'fern',
      title: 'Ferns',
      rank: 0,
      imageUrl: 'https://example.com/fern.png',
    ),
    const Category(
      id: 2,
      name: 'cacti',
      title: 'Cacti and Succulents',
      rank: 1,
      imageUrl: 'https://example.com/cacti.png',
    ),
  ];

  group('GetCategories', () {
    test('should return categories from repository on success', () async {
      // Arrange
      when(
        () => mockRepository.getCategories(),
      ).thenAnswer((_) async => Right(testCategories));

      // Act
      final result = await useCase();

      // Assert
      expect(result, Right(testCategories));
      verify(() => mockRepository.getCategories()).called(1);
      verifyNoMoreInteractions(mockRepository);
    });

    test('should return failure from repository on error', () async {
      // Arrange
      const failure = ServerFailure('Failed to load categories');
      when(
        () => mockRepository.getCategories(),
      ).thenAnswer((_) async => const Left(failure));

      // Act
      final result = await useCase();

      // Assert
      expect(result, const Left(failure));
      verify(() => mockRepository.getCategories()).called(1);
      verifyNoMoreInteractions(mockRepository);
    });

    test('should return network failure when no connection', () async {
      // Arrange
      const failure = NetworkFailure('No internet connection');
      when(
        () => mockRepository.getCategories(),
      ).thenAnswer((_) async => const Left(failure));

      // Act
      final result = await useCase();

      // Assert
      expect(result, const Left(failure));
      verify(() => mockRepository.getCategories()).called(1);
    });
  });
}
