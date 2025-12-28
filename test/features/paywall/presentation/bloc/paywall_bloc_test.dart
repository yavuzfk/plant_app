import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:plant_app/core/error/failures.dart';
import 'package:plant_app/features/paywall/domain/entities/paywall_data.dart';
import 'package:plant_app/features/paywall/domain/entities/premium_feature.dart';
import 'package:plant_app/features/paywall/domain/entities/subscription_plan.dart';
import 'package:plant_app/features/paywall/domain/usecases/get_paywall_data.dart';
import 'package:plant_app/features/paywall/presentation/bloc/paywall_bloc.dart';

class MockGetPaywallData extends Mock implements GetPaywallData {}

void main() {
  group('PaywallBloc', () {
    late PaywallBloc paywallBloc;
    late MockGetPaywallData mockGetPaywallData;

    const testPaywallData = PaywallData(
      title: 'PlantApp Premium',
      subtitle: 'Access All Features',
      features: [
        PremiumFeature(
          icon: 'scan',
          title: 'Unlimited',
          description: 'Plant Identify',
        ),
        PremiumFeature(icon: 'speed', title: 'Faster', description: 'Process'),
      ],
      plans: [
        SubscriptionPlan(
          id: 'monthly',
          name: '1 Month',
          price: 2.99,
          currency: '\$',
          period: 'month',
          isAutoRenewable: true,
        ),
        SubscriptionPlan(
          id: 'yearly',
          name: '1 Year',
          price: 529.99,
          currency: '\$',
          period: 'year',
          isAutoRenewable: true,
          trialDays: '3',
          discountPercentage: '50%',
        ),
      ],
      ctaButtonText: 'Try free for 3 days',
    );

    setUp(() {
      mockGetPaywallData = MockGetPaywallData();

      when(
        () => mockGetPaywallData(),
      ).thenAnswer((_) async => const Right(testPaywallData));

      paywallBloc = PaywallBloc(mockGetPaywallData);
    });

    tearDown(() {
      paywallBloc.close();
    });

    test('initial state should be PaywallState with loading true', () {
      expect(
        paywallBloc.state,
        equals(
          const PaywallState(
            paywallData: null,
            selectedPlanId: null,
            isLoading: true,
            isClosed: false,
          ),
        ),
      );
    });

    group('LoadPaywallData', () {
      blocTest<PaywallBloc, PaywallState>(
        'successfully loads paywall data and selects yearly plan by default',
        build: () {
          final getData = MockGetPaywallData();
          when(
            () => getData(),
          ).thenAnswer((_) async => const Right(testPaywallData));
          return PaywallBloc(getData);
        },
        act: (bloc) => bloc.add(const PaywallEvent.loadPaywallData()),
        wait: const Duration(milliseconds: 100),
        verify: (bloc) {
          expect(bloc.state.paywallData, testPaywallData);
          expect(bloc.state.selectedPlanId, 'yearly');
          expect(bloc.state.isLoading, false);
          expect(bloc.state.errorMessage, null);
        },
      );

      blocTest<PaywallBloc, PaywallState>(
        'selects first plan if no yearly plan available',
        build: () {
          final getData = MockGetPaywallData();
          const dataWithoutYearly = PaywallData(
            title: 'Test',
            subtitle: 'Test',
            features: [],
            plans: [
              SubscriptionPlan(
                id: 'monthly',
                name: '1 Month',
                price: 2.99,
                currency: '\$',
                period: 'month',
                isAutoRenewable: true,
              ),
            ],
            ctaButtonText: 'Test',
          );
          when(
            () => getData(),
          ).thenAnswer((_) async => const Right(dataWithoutYearly));
          return PaywallBloc(getData);
        },
        act: (bloc) => bloc.add(const PaywallEvent.loadPaywallData()),
        wait: const Duration(milliseconds: 100),
        verify: (bloc) {
          expect(bloc.state.selectedPlanId, 'monthly');
        },
      );

      blocTest<PaywallBloc, PaywallState>(
        'handles error when loading fails',
        build: () {
          final getData = MockGetPaywallData();
          when(() => getData()).thenAnswer(
            (_) async => const Left(DataSourceFailure('Failed to load data')),
          );
          return PaywallBloc(getData);
        },
        act: (bloc) => bloc.add(const PaywallEvent.loadPaywallData()),
        wait: const Duration(milliseconds: 100),
        verify: (bloc) {
          expect(bloc.state.paywallData, null);
          expect(bloc.state.isLoading, false);
          expect(bloc.state.errorMessage, 'Failed to load data');
        },
      );
    });

    group('PlanSelected', () {
      blocTest<PaywallBloc, PaywallState>(
        'updates selected plan when plan is selected',
        build: () => paywallBloc,
        seed: () => const PaywallState(
          paywallData: testPaywallData,
          selectedPlanId: 'yearly',
          isLoading: false,
          isClosed: false,
        ),
        act: (bloc) => bloc.add(const PaywallEvent.planSelected('monthly')),
        expect: () => [
          const PaywallState(
            paywallData: testPaywallData,
            selectedPlanId: 'monthly',
            isLoading: false,
            isClosed: false,
          ),
        ],
      );
    });

    group('ClosePressed', () {
      blocTest<PaywallBloc, PaywallState>(
        'marks paywall as closed when close button pressed',
        build: () => paywallBloc,
        seed: () => const PaywallState(
          paywallData: testPaywallData,
          selectedPlanId: 'yearly',
          isLoading: false,
          isClosed: false,
        ),
        act: (bloc) => bloc.add(const PaywallEvent.closePressed()),
        expect: () => [
          const PaywallState(
            paywallData: testPaywallData,
            selectedPlanId: 'yearly',
            isLoading: false,
            isClosed: true,
          ),
        ],
      );
    });

    group('StartSubscription', () {
      blocTest<PaywallBloc, PaywallState>(
        'marks paywall as closed when subscription is started',
        build: () => paywallBloc,
        seed: () => const PaywallState(
          paywallData: testPaywallData,
          selectedPlanId: 'yearly',
          isLoading: false,
          isClosed: false,
        ),
        act: (bloc) => bloc.add(const PaywallEvent.startSubscription()),
        expect: () => [
          const PaywallState(
            paywallData: testPaywallData,
            selectedPlanId: 'yearly',
            isLoading: false,
            isClosed: true,
          ),
        ],
      );
    });

    group('Multiple events', () {
      blocTest<PaywallBloc, PaywallState>(
        'handles plan selection and subscription flow in sequence',
        build: () => paywallBloc,
        seed: () => const PaywallState(
          paywallData: testPaywallData,
          selectedPlanId: 'yearly',
          isLoading: false,
          isClosed: false,
        ),
        act: (bloc) => bloc
          ..add(const PaywallEvent.planSelected('monthly'))
          ..add(const PaywallEvent.planSelected('yearly'))
          ..add(const PaywallEvent.startSubscription()),
        expect: () => [
          const PaywallState(
            paywallData: testPaywallData,
            selectedPlanId: 'monthly',
            isLoading: false,
            isClosed: false,
          ),
          const PaywallState(
            paywallData: testPaywallData,
            selectedPlanId: 'yearly',
            isLoading: false,
            isClosed: false,
          ),
          const PaywallState(
            paywallData: testPaywallData,
            selectedPlanId: 'yearly',
            isLoading: false,
            isClosed: true,
          ),
        ],
      );
    });
  });
}
