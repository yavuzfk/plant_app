import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:plant_app/core/constants/app_constants.dart';
import 'package:plant_app/core/network/api_service.dart';
import 'package:plant_app/core/network/dio_client.dart';
import 'package:plant_app/core/theme/app_colors.dart';
import 'package:plant_app/features/home/data/datasources/home_remote_datasource.dart';
import 'package:plant_app/features/home/data/repo/home_repository_impl.dart';
import 'package:plant_app/features/home/domain/entities/category.dart';
import 'package:plant_app/features/home/domain/usecases/get_categories.dart';
import 'package:plant_app/features/home/domain/usecases/get_questions.dart';
import 'package:plant_app/features/home/presentation/bloc/home_bloc.dart';
import 'package:plant_app/features/home/presentation/widgets/category_card.dart';
import 'package:plant_app/features/home/presentation/widgets/greeting_section.dart';
import 'package:plant_app/features/home/presentation/widgets/premium_banner.dart';
import 'package:plant_app/features/home/presentation/widgets/question_card.dart';
import 'package:plant_app/features/home/presentation/widgets/search_bar_widget.dart';

@RoutePage()
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    //TODO: Use get_it or injectable
    // Manual dependency injection
    final dio = DioClient.createDio();
    final apiService = ApiServiceImpl(dio);
    final dataSource = HomeRemoteDataSourceImpl(apiService);
    final repository = HomeRepositoryImpl(dataSource);
    final getCategoriesUseCase = GetCategories(repository);
    final getQuestionsUseCase = GetQuestions(repository);

    return BlocProvider(
      create: (context) => HomeBloc(getCategoriesUseCase, getQuestionsUseCase),
      child: const HomeView(),
    );
  }
}

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: BlocBuilder<HomeBloc, HomeState>(
        builder: (context, state) {
          if (state.isLoading) {
            return Center(
              child: CircularProgressIndicator(color: AppColors.primaryGreen),
            );
          }

          if (state.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.error_outline,
                    size: AppConstants.iconSizeErrorLarge,
                    color: AppColors.errorColor,
                  ),
                  const SizedBox(height: AppConstants.spacingLarge),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppConstants.paywallIconSize,
                    ),
                    child: Text(
                      state.errorMessage ?? 'An error occurred',
                      style: const TextStyle(
                        fontSize: AppConstants.fontSizeMedium,
                        color: AppColors.textSecondary,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: AppConstants.spacingSection),
                  ElevatedButton(
                    onPressed: () {
                      context.read<HomeBloc>().add(
                        const HomeEvent.loadHomeData(),
                      );
                    },
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          return CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: SizedBox(
                  height: MediaQuery.of(context).padding.top +
                      AppConstants.spacingLarge,
                ),
              ),
              const SliverToBoxAdapter(child: GreetingSection()),
              const SliverToBoxAdapter(
                child: SizedBox(height: AppConstants.spacingExtraLarge),
              ),
              const SliverToBoxAdapter(child: SearchBarWidget()),
              const SliverToBoxAdapter(
                child: SizedBox(height: AppConstants.spacingLarge),
              ),
              SliverToBoxAdapter(
                child: PremiumBanner(
                  onTap: () {
                    // TODO: Navigate to premium/paywall
                  },
                ),
              ),
              const SliverToBoxAdapter(
                child: SizedBox(height: AppConstants.spacingSection),
              ),
              _buildQuestionsSection(context, state, screenWidth),
              const SliverToBoxAdapter(
                child: SizedBox(height: AppConstants.spacingPage),
              ),
              _buildCategoriesSection(context, state, screenWidth),
              SliverToBoxAdapter(
                child: SizedBox(
                  height: MediaQuery.of(context).padding.bottom + 100,
                ),
              ),
            ],
          );
        },
      ),
      floatingActionButton: SizedBox(
        width: 64,
        height: 64,
        child: FloatingActionButton(
          onPressed: () {
            // TODO: Navigate to scanner/camera page
          },
          backgroundColor: AppColors.primaryGreen,
          elevation: 8,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Icon(
            Icons.qr_code_scanner,
            color: Colors.white,
            size: 30,
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: _buildBottomNavigationBar(context),
    );
  }

  Widget _buildQuestionsSection(
    BuildContext context,
    HomeState state,
    double screenWidth,
  ) {
    if (state.questions.isEmpty) {
      return const SliverToBoxAdapter(child: SizedBox.shrink());
    }

    // Calculate card width based on screen width for responsiveness
    final cardWidth = (screenWidth - 60) *
        AppConstants.homeQuestionCardWidthRatio;
    final cardHeight = cardWidth * AppConstants.homeQuestionCardHeightRatio;

    return SliverToBoxAdapter(
      child: SizedBox(
        height: cardHeight,
        child: ListView.separated(
          padding: const EdgeInsets.symmetric(
            horizontal: AppConstants.defaultPadding,
          ),
          scrollDirection: Axis.horizontal,
          itemCount: state.questions.length,
          separatorBuilder: (context, index) => const SizedBox(
            width: AppConstants.spacingDefault,
          ),
          itemBuilder: (context, index) {
            final question = state.questions[index];
            return SizedBox(
              width: cardWidth,
              child: QuestionCard(
                question: question,
                onTap: () {
                  // TODO: Open question URL in webview or browser
                },
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildCategoriesSection(
    BuildContext context,
    HomeState state,
    double screenWidth,
  ) {
    if (state.categories.isEmpty) {
      return const SliverToBoxAdapter(child: SizedBox.shrink());
    }

    // Sort categories by rank
    final sortedCategories = List<Category>.from(state.categories)
      ..sort((a, b) => a.rank.compareTo(b.rank));

    // Calculate responsive card dimensions
    final availableWidth =
        screenWidth - (AppConstants.defaultPadding * 2);
    final cardWidth = (availableWidth - AppConstants.spacingLarge) / 2;
    final cardHeight = cardWidth * 1.1;

    return SliverPadding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppConstants.defaultPadding,
      ),
      sliver: SliverGrid(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: AppConstants.spacingLarge,
          crossAxisSpacing: AppConstants.spacingLarge,
          childAspectRatio: cardWidth / cardHeight,
        ),
        delegate: SliverChildBuilderDelegate((context, index) {
          final category = sortedCategories[index];
          return CategoryCard(
            category: category,
            onTap: () {
              context.read<HomeBloc>().add(
                HomeEvent.categorySelected(category),
              );
              // TODO: Navigate to category details
            },
          );
        }, childCount: sortedCategories.length),
      ),
    );
  }

  Widget _buildBottomNavigationBar(BuildContext context) {
    return BottomAppBar(
      shape: const CircularNotchedRectangle(),
      notchMargin: AppConstants.homeNotchMargin,
      elevation: AppConstants.homeFabElevation,
      color: AppColors.white,
      padding: EdgeInsets.zero,
      height: AppConstants.homeBottomNavHeight,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(Icons.home, 'Home', true),
          _buildNavItem(Icons.shield_outlined, 'Diagnose', false),
          const SizedBox(width: AppConstants.homeFabSize),
          _buildNavItem(Icons.local_florist_outlined, 'My Garden', false),
          _buildNavItem(Icons.person_outline, 'Profile', false),
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, bool isActive) {
    return Expanded(
      child: InkWell(
        onTap: () {
          // TODO: Navigate to respective page
        },
        child: SizedBox(
          height: AppConstants.homeBottomNavHeight,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                color:
                    isActive ? AppColors.primaryGreen : AppColors.borderGrey,
                size: AppConstants.iconSizeDefault,
              ),
              const SizedBox(height: AppConstants.spacingSmall),
              Text(
                label,
                style: TextStyle(
                  fontSize: AppConstants.fontSizeSmall,
                  fontWeight: FontWeight.w500,
                  color:
                      isActive ? AppColors.primaryGreen : AppColors.borderGrey,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
