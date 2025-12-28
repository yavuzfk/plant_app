part of 'home_bloc.dart';

@freezed
class HomeEvent with _$HomeEvent {
  const factory HomeEvent.loadHomeData() = _LoadHomeData;
  const factory HomeEvent.categorySelected(Category category) = _CategorySelected;
}

