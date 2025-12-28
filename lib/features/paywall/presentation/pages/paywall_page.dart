import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:plant_app/core/constants/app_constants.dart';
import 'package:plant_app/core/constants/app_images.dart';
import 'package:plant_app/core/router/app_router.dart';
import 'package:plant_app/core/theme/app_colors.dart';
import 'package:plant_app/core/widgets/error_state_widget.dart';
import 'package:plant_app/core/widgets/loading_widget.dart';
import 'package:plant_app/features/paywall/data/datasources/paywall_local_datasource.dart';
import 'package:plant_app/features/paywall/data/repo/paywall_repository_impl.dart';
import 'package:plant_app/features/paywall/domain/entities/paywall_data.dart';
import 'package:plant_app/features/paywall/domain/usecases/get_paywall_data.dart';
import 'package:plant_app/features/paywall/presentation/bloc/paywall_bloc.dart';
import 'package:plant_app/features/paywall/presentation/widgets/feature_card.dart';
import 'package:plant_app/features/paywall/presentation/widgets/plan_card.dart';
import 'package:plant_app/features/paywall/presentation/widgets/premium_button.dart';

@RoutePage()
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
            body: LoadingWidget(),
          );
        }

        if (state.errorMessage != null) {
          return Scaffold(
            backgroundColor: AppColors.paywallOverlay,
            body: ErrorStateWidget(
              errorMessage: state.errorMessage,
              onRetry: () {
                context.read<PaywallBloc>().add(
                  const PaywallEvent.loadPaywallData(),
                );
              },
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
                image: AppImage.paywallPlant.assetImage,
                fit: BoxFit.cover,
                colorFilter: ColorFilter.mode(
                  Colors.black.withOpacity(
                    AppConstants.paywallBackgroundOpacity,
                  ),
                  BlendMode.darken,
                ),
              ),
            ),
            child: SafeArea(
              child: Column(
                children: [
                  // Close Button
                  Padding(
                    padding: const EdgeInsets.all(AppConstants.spacingLarge),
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
                            size: AppConstants.paywallCloseIconSize,
                          ),
                        ),
                      ),
                    ),
                  ),

                  const Spacer(flex: 3),

                  // Main Content
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppConstants.defaultPadding,
                    ),
                    child: Column(
                      children: [
                        // Title with bold PlantApp
                        RichText(
                          textAlign: TextAlign.center,
                          text: const TextSpan(
                            style: TextStyle(
                              fontSize: AppConstants.fontSizeTitle,
                              fontWeight: FontWeight.w600,
                              color: AppColors.backgroundLight,
                            ),
                            children: [
                              TextSpan(
                                text: 'PlantApp',
                                style: TextStyle(fontWeight: FontWeight.w800),
                              ),
                              TextSpan(text: ' Premium'),
                            ],
                          ),
                        ),
                        const SizedBox(height: AppConstants.spacingMedium),

                        // Subtitle
                        Text(
                          paywallData.subtitle,
                          style: const TextStyle(
                            fontSize: AppConstants.fontSizeMedium,
                            fontWeight: FontWeight.w400,
                            color: AppColors.backgroundLight,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: AppConstants.spacingSection),

                        // Features
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: paywallData.features.map((feature) {
                            return Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: AppConstants.spacingSmall,
                              ),
                              child: FeatureCard(feature: feature),
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: AppConstants.spacingSection),

                        // Subscription Plans
                        ...paywallData.plans.map((plan) {
                          final isSelected = state.selectedPlanId == plan.id;
                          return Padding(
                            padding: const EdgeInsets.only(
                              bottom: AppConstants.spacingLarge,
                            ),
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
                        const SizedBox(height: AppConstants.spacingSection),

                        // Subscription Button
                        PremiumButton(
                          text: paywallData.ctaButtonText,
                          onPressed: () {
                            context.read<PaywallBloc>().add(
                              const PaywallEvent.startSubscription(),
                            );
                          },
                        ),
                        const SizedBox(height: AppConstants.spacingLarge),

                        // Disclaimer
                        _buildDisclaimerText(state.selectedPlanId, paywallData),
                        const SizedBox(height: AppConstants.spacingLarge),

                        // Footer Links
                        _buildFooterLinks(),
                        const SizedBox(height: AppConstants.spacingSection),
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
          context.router.replace(const HomeRoute());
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
        height: AppConstants.lineHeightMedium,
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
