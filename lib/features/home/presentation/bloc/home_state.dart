part of 'home_bloc.dart';

@freezed
abstract class HomeState with _$HomeState {
  const factory HomeState({
    @Default([]) List<Category> categories,
    @Default([]) List<Question> questions,
    @Default(true) bool isLoading,
    @Default(false) bool hasError,
    String? errorMessage,
    Category? selectedCategory,
  }) = _HomeState;
}

