import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:plant_app/core/constants/app_images.dart';
import 'package:plant_app/core/error/failures.dart';
import 'package:plant_app/features/onboarding/domain/entities/onboarding_item.dart';
import 'package:plant_app/features/onboarding/domain/usecases/get_onboarding_items.dart';
import 'package:plant_app/features/onboarding/presentation/bloc/onboarding_bloc.dart';

class MockGetOnboardingItems extends Mock implements GetOnboardingItems {}

void main() {
  group('OnboardingBloc', () {
    late OnboardingBloc onboardingBloc;
    late MockGetOnboardingItems mockGetOnboardingItems;

    final testOnboardingItems = [
      OnboardingItem(
        imagePath: AppImage.welcomePlant.path,
        titlePrefix: 'Welcome to ',
        titleHighlight: 'PlantApp',
        description: 'Test description',
        isWelcomePage: true,
      ),
      OnboardingItem(
        imagePath: AppImage.onboardingPlantScan.path,
        titlePrefix: 'Test ',
        titleHighlight: 'Scan',
        description: '',
      ),
      OnboardingItem(
        imagePath: AppImage.onboardingPlantCare.path,
        titlePrefix: 'Test ',
        titleHighlight: 'Care',
        description: '',
      ),
    ];

    setUp(() {
      mockGetOnboardingItems = MockGetOnboardingItems();

      when(
        () => mockGetOnboardingItems(),
      ).thenAnswer((_) async => Right(testOnboardingItems));

      onboardingBloc = OnboardingBloc(mockGetOnboardingItems);
    });

    tearDown(() {
      onboardingBloc.close();
    });

    test(
      'initial state should be OnboardingState with empty items and loading true',
      () {
        expect(
          onboardingBloc.state,
          equals(
            const OnboardingState(
              currentIndex: 0,
              isCompleted: false,
              items: [],
              isLoading: true,
            ),
          ),
        );
      },
    );

    group('LoadOnboardingData', () {
      blocTest<OnboardingBloc, OnboardingState>(
        'successfully loads onboarding items',
        build: () {
          final getItems = MockGetOnboardingItems();
          when(
            () => getItems(),
          ).thenAnswer((_) async => Right(testOnboardingItems));
          return OnboardingBloc(getItems);
        },
        act: (bloc) => bloc.add(const OnboardingEvent.loadOnboardingData()),
        wait: const Duration(milliseconds: 100),
        verify: (bloc) {
          expect(bloc.state.items, testOnboardingItems);
          expect(bloc.state.isLoading, false);
          expect(bloc.state.errorMessage, null);
        },
      );

      blocTest<OnboardingBloc, OnboardingState>(
        'handles error when loading fails',
        build: () {
          final getItems = MockGetOnboardingItems();
          when(() => getItems()).thenAnswer(
            (_) async => const Left(DataSourceFailure('Failed to load data')),
          );
          return OnboardingBloc(getItems);
        },
        act: (bloc) => bloc.add(const OnboardingEvent.loadOnboardingData()),
        wait: const Duration(milliseconds: 100),
        verify: (bloc) {
          expect(bloc.state.items, isEmpty);
          expect(bloc.state.isLoading, false);
          expect(bloc.state.errorMessage, 'Failed to load data');
        },
      );
    });

    blocTest<OnboardingBloc, OnboardingState>(
      'emits updated index when PageChangedEvent is added',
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
