import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:plant_app/core/constants/app_images.dart';
import 'package:plant_app/core/error/failures.dart';
import 'package:plant_app/features/onboarding/domain/entities/onboarding_item.dart';
import 'package:plant_app/features/onboarding/domain/usecases/get_onboarding_items.dart';
import 'package:plant_app/features/onboarding/presentation/bloc/onboarding_bloc.dart';

// Mock use case
class MockGetOnboardingItems extends Mock implements GetOnboardingItems {}

void main() {
  group('OnboardingBloc', () {
    late OnboardingBloc onboardingBloc;
    late MockGetOnboardingItems mockGetOnboardingItems;

    // Test data
    final testOnboardingItems = [
      const OnboardingItem(
        imagePath: AppImages.plantWelcome,
        titlePrefix: 'Welcome to ',
        titleHighlight: 'PlantApp',
        description: 'Test description',
        isWelcomePage: true,
      ),
      const OnboardingItem(
        imagePath: AppImages.plantScan,
        titlePrefix: 'Test ',
        titleHighlight: 'Scan',
        description: '',
      ),
      const OnboardingItem(
        imagePath: AppImages.plantCare,
        titlePrefix: 'Test ',
        titleHighlight: 'Care',
        description: '',
      ),
    ];

    setUp(() {
      mockGetOnboardingItems = MockGetOnboardingItems();
      onboardingBloc = OnboardingBloc(mockGetOnboardingItems);
    });

    tearDown(() {
      onboardingBloc.close();
    });

    test('initial state should be OnboardingState with empty items and loading true', () {
      expect(
        onboardingBloc.state,
        equals(const OnboardingState(
          currentIndex: 0,
          isCompleted: false,
          items: [],
          isLoading: true,
        )),
      );
    });

    group('LoadOnboardingData', () {
      blocTest<OnboardingBloc, OnboardingState>(
        'emits loading then items when LoadOnboardingData succeeds',
        setUp: () {
          when(() => mockGetOnboardingItems())
              .thenAnswer((_) async => Right(testOnboardingItems));
        },
        build: () => onboardingBloc,
        act: (bloc) => bloc.add(const OnboardingEvent.loadOnboardingData()),
        expect: () => [
          const OnboardingState(
            currentIndex: 0,
            isCompleted: false,
            items: [],
            isLoading: true,
            errorMessage: null,
          ),
          OnboardingState(
            currentIndex: 0,
            isCompleted: false,
            items: testOnboardingItems,
            isLoading: false,
            errorMessage: null,
          ),
        ],
        verify: (_) {
          verify(() => mockGetOnboardingItems()).called(1);
        },
      );

      blocTest<OnboardingBloc, OnboardingState>(
        'emits loading then error when LoadOnboardingData fails',
        setUp: () {
          when(() => mockGetOnboardingItems()).thenAnswer(
            (_) async => const Left(DataSourceFailure('Failed to load data')),
          );
        },
        build: () => onboardingBloc,
        act: (bloc) => bloc.add(const OnboardingEvent.loadOnboardingData()),
        expect: () => [
          const OnboardingState(
            currentIndex: 0,
            isCompleted: false,
            items: [],
            isLoading: true,
            errorMessage: null,
          ),
          const OnboardingState(
            currentIndex: 0,
            isCompleted: false,
            items: [],
            isLoading: false,
            errorMessage: 'Failed to load data',
          ),
        ],
        verify: (_) {
          verify(() => mockGetOnboardingItems()).called(1);
        },
      );
    });

    group('PageChanged', () {
      blocTest<OnboardingBloc, OnboardingState>(
        'emits updated index when PageChanged is added',
        build: () => onboardingBloc,
        seed: () => OnboardingState(
          currentIndex: 0,
          isCompleted: false,
          items: testOnboardingItems,
          isLoading: false,
          errorMessage: null,
        ),
        act: (bloc) => bloc.add(const OnboardingEvent.pageChanged(1)),
        expect: () => [
          OnboardingState(
            currentIndex: 1,
            isCompleted: false,
            items: testOnboardingItems,
            isLoading: false,
            errorMessage: null,
          ),
        ],
      );

      blocTest<OnboardingBloc, OnboardingState>(
        'emits updated index when PageChanged is added with index 2',
        build: () => onboardingBloc,
        seed: () => OnboardingState(
          currentIndex: 0,
          isCompleted: false,
          items: testOnboardingItems,
          isLoading: false,
          errorMessage: null,
        ),
        act: (bloc) => bloc.add(const OnboardingEvent.pageChanged(2)),
        expect: () => [
          OnboardingState(
            currentIndex: 2,
            isCompleted: false,
            items: testOnboardingItems,
            isLoading: false,
            errorMessage: null,
          ),
        ],
      );
    });

    group('ContinueButtonPressed', () {
      blocTest<OnboardingBloc, OnboardingState>(
        'emits next page when ContinueButtonPressed on first page',
        build: () => onboardingBloc,
        seed: () => OnboardingState(
          currentIndex: 0,
          isCompleted: false,
          items: testOnboardingItems,
          isLoading: false,
          errorMessage: null,
        ),
        act: (bloc) => bloc.add(const OnboardingEvent.continueButtonPressed()),
        expect: () => [
          OnboardingState(
            currentIndex: 1,
            isCompleted: false,
            items: testOnboardingItems,
            isLoading: false,
            errorMessage: null,
          ),
        ],
      );

      blocTest<OnboardingBloc, OnboardingState>(
        'emits next page when ContinueButtonPressed on second page',
        build: () => onboardingBloc,
        seed: () => OnboardingState(
          currentIndex: 1,
          isCompleted: false,
          items: testOnboardingItems,
          isLoading: false,
          errorMessage: null,
        ),
        act: (bloc) => bloc.add(const OnboardingEvent.continueButtonPressed()),
        expect: () => [
          OnboardingState(
            currentIndex: 2,
            isCompleted: false,
            items: testOnboardingItems,
            isLoading: false,
            errorMessage: null,
          ),
        ],
      );

      blocTest<OnboardingBloc, OnboardingState>(
        'emits completed state when ContinueButtonPressed on last page',
        build: () => onboardingBloc,
        seed: () => OnboardingState(
          currentIndex: 2,
          isCompleted: false,
          items: testOnboardingItems,
          isLoading: false,
          errorMessage: null,
        ),
        act: (bloc) => bloc.add(const OnboardingEvent.continueButtonPressed()),
        expect: () => [
          OnboardingState(
            currentIndex: 2,
            isCompleted: true,
            items: testOnboardingItems,
            isLoading: false,
            errorMessage: null,
          ),
        ],
      );
    });

    group('Multiple events', () {
      blocTest<OnboardingBloc, OnboardingState>(
        'handles multiple page changes correctly',
        build: () => onboardingBloc,
        seed: () => OnboardingState(
          currentIndex: 0,
          isCompleted: false,
          items: testOnboardingItems,
          isLoading: false,
          errorMessage: null,
        ),
        act: (bloc) => bloc
          ..add(const OnboardingEvent.pageChanged(1))
          ..add(const OnboardingEvent.pageChanged(2))
          ..add(const OnboardingEvent.pageChanged(0)),
        expect: () => [
          OnboardingState(
            currentIndex: 1,
            isCompleted: false,
            items: testOnboardingItems,
            isLoading: false,
            errorMessage: null,
          ),
          OnboardingState(
            currentIndex: 2,
            isCompleted: false,
            items: testOnboardingItems,
            isLoading: false,
            errorMessage: null,
          ),
          OnboardingState(
            currentIndex: 0,
            isCompleted: false,
            items: testOnboardingItems,
            isLoading: false,
            errorMessage: null,
          ),
        ],
      );

      blocTest<OnboardingBloc, OnboardingState>(
        'navigates through all pages using continue button',
        build: () => onboardingBloc,
        seed: () => OnboardingState(
          currentIndex: 0,
          isCompleted: false,
          items: testOnboardingItems,
          isLoading: false,
          errorMessage: null,
        ),
        act: (bloc) => bloc
          ..add(const OnboardingEvent.continueButtonPressed())
          ..add(const OnboardingEvent.continueButtonPressed())
          ..add(const OnboardingEvent.continueButtonPressed()),
        expect: () => [
          OnboardingState(
            currentIndex: 1,
            isCompleted: false,
            items: testOnboardingItems,
            isLoading: false,
            errorMessage: null,
          ),
          OnboardingState(
            currentIndex: 2,
            isCompleted: false,
            items: testOnboardingItems,
            isLoading: false,
            errorMessage: null,
          ),
          OnboardingState(
            currentIndex: 2,
            isCompleted: true,
            items: testOnboardingItems,
            isLoading: false,
            errorMessage: null,
          ),
        ],
      );
    });
  });
}

