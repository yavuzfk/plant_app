import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:plant_app/features/onboarding/domain/entities/onboarding_item.dart';
import 'package:plant_app/features/onboarding/domain/usecases/get_onboarding_items.dart';

part 'onboarding_bloc.freezed.dart';
part 'onboarding_event.dart';
part 'onboarding_state.dart';

class OnboardingBloc extends Bloc<OnboardingEvent, OnboardingState> {
  final GetOnboardingItems _getOnboardingItems;

  OnboardingBloc(this._getOnboardingItems) : super(const OnboardingState()) {
    on<_LoadOnboardingData>(_loadOnboardingData);
    on<_PageChanged>(_pageChanged);
    on<_ContinueButtonPressed>(_continueButtonPressed);

    add(OnboardingEvent.loadOnboardingData());
  }

  Future<void> _loadOnboardingData(
    _LoadOnboardingData event,
    Emitter<OnboardingState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));

    final result = await _getOnboardingItems();

    result.fold(
      (failure) {
        emit(
          state.copyWith(
            items: [],
            isLoading: false,
            errorMessage: failure.message,
          ),
        );
      },
      (items) {
        emit(
          state.copyWith(items: items, isLoading: false, errorMessage: null),
        );
      },
    );
  }

  FutureOr<void> _pageChanged(
    _PageChanged event,
    Emitter<OnboardingState> emit,
  ) {
    emit(state.copyWith(currentIndex: event.index));
  }

  FutureOr<void> _continueButtonPressed(
    _ContinueButtonPressed event,
    Emitter<OnboardingState> emit,
  ) {
    final totalPages = state.items.length;
    if (state.currentIndex < totalPages - 1) {
      emit(state.copyWith(currentIndex: state.currentIndex + 1));
    } else {
      emit(state.copyWith(isCompleted: true));
    }
  }
}
