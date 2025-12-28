import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:plant_app/features/paywall/domain/entities/paywall_data.dart';
import 'package:plant_app/features/paywall/domain/usecases/get_paywall_data.dart';

part 'paywall_bloc.freezed.dart';
part 'paywall_event.dart';
part 'paywall_state.dart';

class PaywallBloc extends Bloc<PaywallEvent, PaywallState> {
  final GetPaywallData _getPaywallData;

  PaywallBloc(this._getPaywallData) : super(const PaywallState()) {
    on<_LoadPaywallData>(_loadPaywallData);
    on<_PlanSelected>(_planSelected);
    on<_ClosePressed>(_closePressed);
    on<_StartSubscription>(_startSubscription);

    add(const PaywallEvent.loadPaywallData());
  }

  Future<void> _loadPaywallData(
    _LoadPaywallData event,
    Emitter<PaywallState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));

    final result = await _getPaywallData();

    result.fold(
      (failure) {
        emit(
          state.copyWith(
            paywallData: null,
            isLoading: false,
            errorMessage: failure.message,
          ),
        );
      },
      (paywallData) {
        final defaultPlanId = paywallData.plans.isNotEmpty
            ? paywallData.plans
                  .firstWhere(
                    (plan) => plan.period.toLowerCase() == 'year',
                    orElse: () => paywallData.plans.first,
                  )
                  .id
            : null;

        emit(
          state.copyWith(
            paywallData: paywallData,
            selectedPlanId: defaultPlanId,
            isLoading: false,
            errorMessage: null,
          ),
        );
      },
    );
  }

  FutureOr<void> _planSelected(
    _PlanSelected event,
    Emitter<PaywallState> emit,
  ) {
    emit(state.copyWith(selectedPlanId: event.planId));
  }

  FutureOr<void> _closePressed(
    _ClosePressed event,
    Emitter<PaywallState> emit,
  ) {
    emit(state.copyWith(isClosed: true));
  }

  FutureOr<void> _startSubscription(
    _StartSubscription event,
    Emitter<PaywallState> emit,
  ) {
    // TODO: Implement subscription logic
    // For now, just close the paywall
    emit(state.copyWith(isClosed: true));
  }
}
