import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:plant_app/core/constants/app_constants.dart';
import 'package:plant_app/core/theme/app_colors.dart';
import 'package:plant_app/features/home/presentation/pages/home_page.dart';
import 'package:plant_app/features/paywall/data/datasources/paywall_local_datasource.dart';
import 'package:plant_app/features/paywall/data/repo/paywall_repository_impl.dart';
import 'package:plant_app/features/paywall/domain/entities/paywall_data.dart';
import 'package:plant_app/features/paywall/domain/usecases/get_paywall_data.dart';
import 'package:plant_app/features/paywall/presentation/bloc/paywall_bloc.dart';
import 'package:plant_app/features/paywall/presentation/widgets/feature_card.dart';
import 'package:plant_app/features/paywall/presentation/widgets/plan_card.dart';
import 'package:plant_app/features/paywall/presentation/widgets/premium_button.dart';

class PaywallPage extends StatelessWidget {
  const PaywallPage({super.key});

  @override
  Widget build(BuildContext context) {
    //TODO: Use get_it or injectable
    // Manual dependency injection
    // In production, this would use get_it or injectable
    final dataSource = PaywallLocalDataSourceImpl();
    final repository = PaywallRepositoryImpl(dataSource);
    final useCase = GetPaywallData(repository);

    return BlocProvider(
      create: (context) => PaywallBloc(useCase),
      child: const _PaywallView(),
    );
  }
}

class _PaywallView extends StatelessWidget {
  const _PaywallView();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<PaywallBloc, PaywallState>(
      builder: (context, state) {
        if (state.isLoading) {
          return const Scaffold(
            backgroundColor: AppColors.paywallOverlay,
            body: Center(
              child: CircularProgressIndicator(color: AppColors.primaryGreen),
            ),
          );
        }

        if (state.errorMessage != null) {
          return Scaffold(
            backgroundColor: AppColors.paywallOverlay,
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 64, color: Colors.red),
                  const SizedBox(height: 16),
                  Text(
                    state.errorMessage!,
                    style: const TextStyle(
                      fontSize: AppConstants.fontSizeMedium,
                      color: AppColors.backgroundLight,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () {
                      context.read<PaywallBloc>().add(
                        const PaywallEvent.loadPaywallData(),
                      );
                    },
                    child: const Text('Retry'),
                  ),
                ],
              ),
            ),
          );
        }

        final paywallData = state.paywallData;
        if (paywallData == null) {
          return const Scaffold(
            backgroundColor: AppColors.paywallOverlay,
            body: Center(
              child: Text(
                'No paywall data available',
                style: TextStyle(color: AppColors.backgroundLight),
              ),
            ),
          );
        }

        return Scaffold(
          backgroundColor: Colors.transparent,
          body: Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: const AssetImage(
                  //TODO: Update image path dont use hardcoded path
                  'assets/images/paywall/paywall_plant.png',
                ),
                fit: BoxFit.cover,
                colorFilter: ColorFilter.mode(
                  Colors.black.withOpacity(0.5),
                  BlendMode.darken,
                ),
              ),
            ),
            child: SafeArea(
              child: Column(
                children: [
                  // Close Button
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Align(
                      alignment: Alignment.topRight,
                      child: GestureDetector(
                        onTap: () {
                          context.read<PaywallBloc>().add(
                            const PaywallEvent.closePressed(),
                          );
                        },
                        child: Container(
                          width: AppConstants.paywallCloseButtonSize,
                          height: AppConstants.paywallCloseButtonSize,
                          decoration: const BoxDecoration(
                            color: AppColors.paywallCardBorder,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.close,
                            color: AppColors.backgroundLight,
                            size: 20,
                          ),
                        ),
                      ),
                    ),
                  ),

                  const Spacer(flex: 3),

                  // Main Content
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      children: [
                        // Title
                        Text(
                          paywallData.title,
                          style: const TextStyle(
                            fontSize: AppConstants.fontSizeTitle,
                            fontWeight: FontWeight.bold,
                            color: AppColors.backgroundLight,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 8),

                        // Subtitle
                        Text(
                          paywallData.subtitle,
                          style: const TextStyle(
                            fontSize: AppConstants.fontSizeLarge,
                            color: AppColors.backgroundLight,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 32),

                        // Features
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: paywallData.features.map((feature) {
                            return Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                              ),
                              child: FeatureCard(feature: feature),
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 32),

                        // Subscription Plans
                        ...paywallData.plans.map((plan) {
                          final isSelected = state.selectedPlanId == plan.id;
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 16),
                            child: PlanCard(
                              plan: plan,
                              isSelected: isSelected,
                              onTap: () {
                                context.read<PaywallBloc>().add(
                                  PaywallEvent.planSelected(plan.id),
                                );
                              },
                            ),
                          );
                        }),
                        const SizedBox(height: 24),

                        // Subscription Button
                        PremiumButton(
                          text: paywallData.ctaButtonText,
                          onPressed: () {
                            context.read<PaywallBloc>().add(
                              const PaywallEvent.startSubscription(),
                            );
                          },
                        ),
                        const SizedBox(height: 16),

                        // Disclaimer
                        _buildDisclaimerText(state.selectedPlanId, paywallData),
                        const SizedBox(height: 16),

                        // Footer Links
                        _buildFooterLinks(),
                        const SizedBox(height: 24),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
      listener: (context, state) {
        if (state.isClosed) {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (_) => const HomePage()),
          );
        }
      },
    );
  }

  Widget _buildDisclaimerText(String? selectedPlanId, PaywallData paywallData) {
    // Find selected plan to get price
    final selectedPlan = paywallData.plans.firstWhere(
      (plan) => plan.id == selectedPlanId,
      orElse: () {
        return paywallData.plans.first;
      },
    );

    return Text(
      'After the 3-day free trial period you\'ll be charged £${selectedPlan.price.toStringAsFixed(2)} per ${selectedPlan.period} unless you cancel before the trial expires. Yearly Subscription is Auto-Renewable',
      style: const TextStyle(
        fontSize: AppConstants.fontSizeSmall,
        color: AppColors.backgroundLight,
        height: 1.4,
      ),
      textAlign: TextAlign.center,
    );
  }

  Widget _buildFooterLinks() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildLink('Terms'),
        const Text(
          ' • ',
          style: TextStyle(
            color: AppColors.backgroundLight,
            fontSize: AppConstants.fontSizeRegular,
          ),
        ),
        _buildLink('Privacy'),
        const Text(
          ' • ',
          style: TextStyle(
            color: AppColors.backgroundLight,
            fontSize: AppConstants.fontSizeRegular,
          ),
        ),
        _buildLink('Restore'),
      ],
    );
  }

  Widget _buildLink(String text) {
    return GestureDetector(
      onTap: () {
        // TODO: Handle link tap
      },
      child: Text(
        text,
        style: const TextStyle(
          fontSize: AppConstants.fontSizeRegular,
          color: AppColors.backgroundLight,
          decoration: TextDecoration.underline,
        ),
      ),
    );
  }
}
