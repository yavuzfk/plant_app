import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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
                  const Icon(Icons.error_outline, size: 64, color: Colors.red),
                  const SizedBox(height: 16),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: Text(
                      state.errorMessage ?? 'An error occurred',
                      style: const TextStyle(
                        fontSize: 16,
                        color: AppColors.textSecondary,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: 24),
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
              const SliverToBoxAdapter(child: SizedBox(height: 50)),
              const SliverToBoxAdapter(child: GreetingSection()),
              const SliverToBoxAdapter(child: SizedBox(height: 20)),
              const SliverToBoxAdapter(child: SearchBarWidget()),
              const SliverToBoxAdapter(child: SizedBox(height: 16)),
              SliverToBoxAdapter(
                child: PremiumBanner(
                  onTap: () {
                    // TODO: Navigate to premium/paywall
                  },
                ),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 24)),
              _buildQuestionsSection(context, state),
              const SliverToBoxAdapter(child: SizedBox(height: 28)),
              _buildCategoriesSection(context, state),
              const SliverToBoxAdapter(child: SizedBox(height: 40)),
            ],
          );
        },
      ),
      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }

  Widget _buildQuestionsSection(BuildContext context, HomeState state) {
    if (state.questions.isEmpty) {
      return const SliverToBoxAdapter(child: SizedBox.shrink());
    }

    return SliverToBoxAdapter(
      child: SizedBox(
        height: 164,
        child: ListView.separated(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          scrollDirection: Axis.horizontal,
          itemCount: state.questions.length,
          separatorBuilder: (context, index) => const SizedBox(width: 12),
          itemBuilder: (context, index) {
            final question = state.questions[index];
            return QuestionCard(
              question: question,
              onTap: () {
                // TODO: Open question URL in webview or browser
              },
            );
          },
        ),
      ),
    );
  }

  Widget _buildCategoriesSection(BuildContext context, HomeState state) {
    if (state.categories.isEmpty) {
      return const SliverToBoxAdapter(child: SizedBox.shrink());
    }

    // Sort categories by rank
    final sortedCategories = List<Category>.from(state.categories)
      ..sort((a, b) => a.rank.compareTo(b.rank));

    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      sliver: SliverGrid(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          childAspectRatio: 0.85,
        ),
        delegate: SliverChildBuilderDelegate(
          (context, index) {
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
          },
          childCount: sortedCategories.length,
        ),
      ),
    );
  }

  Widget _buildBottomNavigationBar() {
    return Container(
      height: 80,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildNavItem(Icons.home, 'Home', true),
            _buildNavItem(Icons.qr_code_scanner, 'Diagnose', false),
            const SizedBox(width: 60),
            _buildNavItem(Icons.local_florist, 'My Garden', false),
            _buildNavItem(Icons.person_outline, 'Profile', false),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, bool isActive) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          color: isActive ? AppColors.primaryGreen : const Color(0xFFBDBDBD),
          size: 24,
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w500,
            color: isActive ? AppColors.primaryGreen : const Color(0xFFBDBDBD),
          ),
        ),
      ],
    );
  }
}
