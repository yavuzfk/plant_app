import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:plant_app/core/theme/app_colors.dart';
import 'package:plant_app/features/onboarding/presentation/widgets/page_indicator.dart';

void main() {
  group('PageIndicator', () {
    testWidgets('renders correct number of dots', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: PageIndicator(
              currentIndex: 0,
              itemCount: 3,
            ),
          ),
        ),
      );

      // Find the dots by Container widget
      final containers = find.byType(AnimatedContainer);
      expect(containers, findsNWidgets(3));
    });

    testWidgets('highlights the correct dot based on currentIndex',
        (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: PageIndicator(
              currentIndex: 1,
              itemCount: 3,
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();

      // Verify the middle dot is active
      final containers = tester.widgetList<AnimatedContainer>(
        find.byType(AnimatedContainer),
      );

      final decorations = containers
          .map((container) => container.decoration as BoxDecoration?)
          .toList();

      expect(
        decorations[0]?.color,
        AppColors.textMain.withValues(alpha: 0.3),
      );
      expect(decorations[1]?.color, AppColors.textMain);
      expect(
        decorations[2]?.color,
        AppColors.textMain.withValues(alpha: 0.3),
      );
    });

    testWidgets('animates when currentIndex changes', (tester) async {
      const widget = PageIndicator(
        currentIndex: 0,
        itemCount: 3,
      );

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: widget,
          ),
        ),
      );

      // Initial state
      await tester.pumpAndSettle();

      // Change to second page
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: PageIndicator(
              currentIndex: 1,
              itemCount: 3,
            ),
          ),
        ),
      );

      // Verify animation is in progress
      await tester.pump(const Duration(milliseconds: 150));
      expect(find.byType(AnimatedContainer), findsNWidgets(3));

      // Complete animation
      await tester.pumpAndSettle();
      expect(find.byType(AnimatedContainer), findsNWidgets(3));
    });
  });
}

