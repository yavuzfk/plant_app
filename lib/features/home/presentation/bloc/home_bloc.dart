import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:plant_app/features/home/domain/entities/category.dart';
import 'package:plant_app/features/home/domain/entities/question.dart';
import 'package:plant_app/features/home/domain/usecases/get_categories.dart';
import 'package:plant_app/features/home/domain/usecases/get_questions.dart';

part 'home_bloc.freezed.dart';
part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final GetCategories _getCategories;
  final GetQuestions _getQuestions;

  HomeBloc(
    this._getCategories,
    this._getQuestions,
  ) : super(const HomeState()) {
    on<_LoadHomeData>(_loadHomeData);
    on<_CategorySelected>(_categorySelected);

    add(const HomeEvent.loadHomeData());
  }

  Future<void> _loadHomeData(
    _LoadHomeData event,
    Emitter<HomeState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, hasError: false, errorMessage: null));

    final categoriesResult = await _getCategories();
    final questionsResult = await _getQuestions();

    categoriesResult.fold(
      (failure) {
        emit(
          state.copyWith(
            isLoading: false,
            hasError: true,
            errorMessage: failure.message,
          ),
        );
      },
      (categories) {
        questionsResult.fold(
          (failure) {
            emit(
              state.copyWith(
                categories: categories,
                isLoading: false,
                hasError: true,
                errorMessage: failure.message,
              ),
            );
          },
          (questions) {
            emit(
              state.copyWith(
                categories: categories,
                questions: questions,
                isLoading: false,
                hasError: false,
                errorMessage: null,
              ),
            );
          },
        );
      },
    );
  }

  FutureOr<void> _categorySelected(
    _CategorySelected event,
    Emitter<HomeState> emit,
  ) {
    emit(state.copyWith(selectedCategory: event.category));
  }
}

