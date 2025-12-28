import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:plant_app/core/error/failures.dart';
import 'package:plant_app/features/home/domain/entities/category.dart';
import 'package:plant_app/features/home/domain/entities/question.dart';
import 'package:plant_app/features/home/domain/usecases/get_categories.dart';
import 'package:plant_app/features/home/domain/usecases/get_questions.dart';
import 'package:plant_app/features/home/presentation/bloc/home_bloc.dart';

class MockGetCategories extends Mock implements GetCategories {}

class MockGetQuestions extends Mock implements GetQuestions {}

void main() {
  group('HomeBloc', () {
    late HomeBloc homeBloc;
    late MockGetCategories mockGetCategories;
    late MockGetQuestions mockGetQuestions;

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

    final testQuestions = [
      const Question(
        id: 1,
        title: 'How to identify plants?',
        subtitle: 'Life Style',
        imageUri: 'https://example.com/card1.png',
        uri: 'https://plantapp.app/blog',
        order: 1,
      ),
      const Question(
        id: 2,
        title: 'Differences Between Species?',
        subtitle: 'Plant Identify',
        imageUri: 'https://example.com/card2.png',
        uri: 'https://plantapp.app/blog2',
        order: 2,
      ),
    ];

    setUp(() {
      mockGetCategories = MockGetCategories();
      mockGetQuestions = MockGetQuestions();

      when(
        () => mockGetCategories(),
      ).thenAnswer((_) async => Right(testCategories));

      when(
        () => mockGetQuestions(),
      ).thenAnswer((_) async => Right(testQuestions));

      homeBloc = HomeBloc(mockGetCategories, mockGetQuestions);
    });

    tearDown(() {
      homeBloc.close();
    });

    test('initial state should be HomeState with loading true', () {
      expect(
        homeBloc.state,
        equals(
          const HomeState(
            categories: [],
            questions: [],
            isLoading: true,
            hasError: false,
          ),
        ),
      );
    });

    group('LoadHomeData', () {
      blocTest<HomeBloc, HomeState>(
        'successfully loads categories and questions',
        build: () {
          final getCategories = MockGetCategories();
          final getQuestions = MockGetQuestions();

          when(() => getCategories())
              .thenAnswer((_) async => Right(testCategories));
          when(() => getQuestions())
              .thenAnswer((_) async => Right(testQuestions));

          return HomeBloc(getCategories, getQuestions);
        },
        act: (bloc) => bloc.add(const HomeEvent.loadHomeData()),
        wait: const Duration(milliseconds: 100),
        verify: (bloc) {
          expect(bloc.state.categories, testCategories);
          expect(bloc.state.questions, testQuestions);
          expect(bloc.state.isLoading, false);
          expect(bloc.state.hasError, false);
          expect(bloc.state.errorMessage, null);
        },
      );

      blocTest<HomeBloc, HomeState>(
        'emits error state when categories loading fails',
        build: () {
          final getCategories = MockGetCategories();
          final getQuestions = MockGetQuestions();

          when(() => getCategories()).thenAnswer(
            (_) async => const Left(ServerFailure('Failed to load')),
          );
          when(() => getQuestions())
              .thenAnswer((_) async => Right(testQuestions));

          return HomeBloc(getCategories, getQuestions);
        },
        act: (bloc) => bloc.add(const HomeEvent.loadHomeData()),
        wait: const Duration(milliseconds: 100),
        verify: (bloc) {
          expect(bloc.state.isLoading, false);
          expect(bloc.state.hasError, true);
          expect(bloc.state.errorMessage, 'Failed to load');
          expect(bloc.state.categories, isEmpty);
        },
      );

      blocTest<HomeBloc, HomeState>(
        'emits error state when questions loading fails',
        build: () {
          final getCategories = MockGetCategories();
          final getQuestions = MockGetQuestions();

          when(() => getCategories())
              .thenAnswer((_) async => Right(testCategories));
          when(() => getQuestions()).thenAnswer(
            (_) async => const Left(NetworkFailure('No connection')),
          );

          return HomeBloc(getCategories, getQuestions);
        },
        act: (bloc) => bloc.add(const HomeEvent.loadHomeData()),
        wait: const Duration(milliseconds: 100),
        verify: (bloc) {
          expect(bloc.state.isLoading, false);
          expect(bloc.state.hasError, true);
          expect(bloc.state.errorMessage, 'No connection');
          expect(bloc.state.categories, testCategories);
        },
      );

      blocTest<HomeBloc, HomeState>(
        'emits loading state then success state',
        build: () {
          final getCategories = MockGetCategories();
          final getQuestions = MockGetQuestions();

          when(() => getCategories())
              .thenAnswer((_) async => Right(testCategories));
          when(() => getQuestions())
              .thenAnswer((_) async => Right(testQuestions));

          return HomeBloc(getCategories, getQuestions);
        },
        act: (bloc) => bloc.add(const HomeEvent.loadHomeData()),
        expect: () => [
          const HomeState(
            categories: [],
            questions: [],
            isLoading: true,
            hasError: false,
          ),
          HomeState(
            categories: testCategories,
            questions: testQuestions,
            isLoading: false,
            hasError: false,
          ),
        ],
      );
    });

    group('CategorySelected', () {
      blocTest<HomeBloc, HomeState>(
        'sets selected category',
        build: () => homeBloc,
        act: (bloc) => bloc.add(HomeEvent.categorySelected(testCategories[0])),
        wait: const Duration(milliseconds: 100),
        verify: (bloc) {
          expect(bloc.state.selectedCategory, testCategories[0]);
        },
      );

      blocTest<HomeBloc, HomeState>(
        'updates selected category when different category selected',
        build: () => homeBloc,
        act: (bloc) {
          bloc.add(HomeEvent.categorySelected(testCategories[0]));
          bloc.add(HomeEvent.categorySelected(testCategories[1]));
        },
        wait: const Duration(milliseconds: 100),
        verify: (bloc) {
          expect(bloc.state.selectedCategory, testCategories[1]);
        },
      );
    });
  });
}

