import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:plant_app/core/storage/app_storage.dart';
import 'package:plant_app/core/theme/app_colors.dart';
import 'package:plant_app/features/onboarding/data/datasources/onboarding_local_datasource.dart';
import 'package:plant_app/features/onboarding/data/repo/onboarding_repository_impl.dart';
import 'package:plant_app/features/onboarding/domain/usecases/get_onboarding_items.dart';
import 'package:plant_app/features/onboarding/presentation/bloc/onboarding_bloc.dart';
import 'package:plant_app/features/onboarding/presentation/widgets/onboarding_content.dart';
import 'package:plant_app/features/onboarding/presentation/widgets/page_indicator.dart';
import 'package:plant_app/features/onboarding/presentation/widgets/primary_button.dart';
import 'package:plant_app/features/paywall/presentation/pages/paywall_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    //TODO: Use get_it or injectable
    // Manual dependency injection
    // In production, this would use get_it or injectable
    final dataSource = OnboardingLocalDataSourceImpl();
    final repository = OnboardingRepositoryImpl(dataSource);
    final useCase = GetOnboardingItems(repository);

    return BlocProvider(
      create: (context) => OnboardingBloc(useCase),
      child: const _OnboardingView(),
    );
  }
}

class _OnboardingView extends StatefulWidget {
  const _OnboardingView();

  @override
  State<_OnboardingView> createState() => __OnboardingViewState();
}

class __OnboardingViewState extends State<_OnboardingView> {
  final PageController _pageController = PageController();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<OnboardingBloc, OnboardingState>(
      builder: (context, state) {
        if (state.isLoading) {
          return Scaffold(
            backgroundColor: AppColors.backgroundBlob,
            body: Center(
              child: CircularProgressIndicator(color: AppColors.primaryGreen),
            ),
          );
        }

        if (state.errorMessage != null) {
          return Scaffold(
            backgroundColor: AppColors.backgroundBlob,
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 64, color: Colors.red),
                  const SizedBox(height: 16),
                  Text(
                    state.errorMessage!,
                    style: const TextStyle(fontSize: 16),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () {
                      context.read<OnboardingBloc>().add(
                        const OnboardingEvent.loadOnboardingData(),
                      );
                    },
                    child: const Text('Retry'),
                  ),
                ],
              ),
            ),
          );
        }

        if (state.items.isEmpty && !state.isLoading) {
          return const Scaffold(
            backgroundColor: AppColors.backgroundBlob,
            body: Center(child: Text('No onboarding data available')),
          );
        }

        return Scaffold(
          backgroundColor: AppColors.backgroundBlob,
          body: Column(
            children: [
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  onPageChanged: (index) {
                    context.read<OnboardingBloc>().add(
                      OnboardingEvent.pageChanged(index),
                    );
                  },
                  itemCount: state.items.length,
                  itemBuilder: (context, index) {
                    return OnboardingContent(item: state.items[index]);
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 0, 24, 16),
                child: Column(
                  children: [
                    PageIndicator(
                      currentIndex: state.currentIndex,
                      itemCount: state.items.length,
                    ),
                    const SizedBox(height: 32),
                    PrimaryButton(
                      text: state.currentIndex == 0
                          ? "Get Started"
                          : "Continue",
                      onPressed: () {
                        context.read<OnboardingBloc>().add(
                          const OnboardingEvent.continueButtonPressed(),
                        );
                        if (state.currentIndex < state.items.length - 1) {
                          _pageController.animateToPage(
                            state.currentIndex + 1,
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                          );
                        }
                      },
                    ),
                    if (state.currentIndex == 0) ...[
                      const SizedBox(height: 12),
                      _buildTermsText(),
                      const SizedBox(height: 20),
                    ] else
                      const SizedBox(height: 20),
                  ],
                ),
              ),
            ],
          ),
        );
      },
      listener: (context, state) async {
        if (state.isCompleted) {
          // Mark onboarding as completed
          final prefs = await SharedPreferences.getInstance();
          final appStorage = AppStorage(prefs);
          await appStorage.setOnboardingCompleted(true);

          // Navigate to paywall
          if (context.mounted) {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (_) => const PaywallPage()),
            );
          }
        }
      },
    );
  }

  Widget _buildTermsText() {
    return RichText(
      textAlign: TextAlign.center,
      text: const TextSpan(
        style: TextStyle(fontSize: 11, color: Color(0xFF9B9B9B), height: 1.5),
        children: [
          TextSpan(text: 'By tapping next, you are agreeing to PlantID\n'),
          TextSpan(
            text: 'Terms of Use',
            style: TextStyle(decoration: TextDecoration.underline),
          ),
          TextSpan(text: ' & '),
          TextSpan(
            text: 'Privacy Policy',
            style: TextStyle(decoration: TextDecoration.underline),
          ),
          TextSpan(text: '.'),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
}
