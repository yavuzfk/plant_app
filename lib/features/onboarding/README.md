# Onboarding Feature

This feature implements the onboarding flow for PlantApp following Clean Architecture principles and BLoC state management pattern.

## Architecture

The feature follows a three-layer architecture:

### Domain Layer (`domain/`)
- **Entities**: `OnboardingItem` - Immutable data class using Freezed
- **Repositories**: (Abstract contracts for data sources)
- **Use Cases**: (Business logic layer - can be added as needed)

### Data Layer (`data/`)
- **Data Sources**: `onboarding_local_datasource.dart` - Contains static onboarding data
- **Models**: (Data transfer objects - currently using entities directly)
- **Repositories**: (Implementations of domain contracts)

### Presentation Layer (`presentation/`)
- **BLoC**: State management using `flutter_bloc`
  - `OnboardingBloc` - Handles page navigation and completion
  - `OnboardingEvent` - User interactions (page changes, button presses)
  - `OnboardingState` - Current state (current page index, completion status)
- **Pages**: `OnboardingPage` - Main onboarding screen
- **Widgets**: Reusable UI components
  - `OnboardingContent` - Displays image, title, and description
  - `PageIndicator` - Shows current page position
  - `PrimaryButton` - Custom button widget

## Features

- ✅ Three-page onboarding flow
- ✅ Smooth page transitions with animations
- ✅ Page indicators
- ✅ Pixel-perfect UI matching Figma design
- ✅ Responsive layout using MediaQuery
- ✅ State management with BLoC
- ✅ Navigation to home screen after completion
- ✅ Terms and privacy policy text

## Usage

```dart
import 'package:plant_app/features/onboarding/presentation/pages/onboarding_page.dart';

// Navigate to onboarding
Navigator.of(context).push(
  MaterialPageRoute(builder: (_) => const OnboardingPage()),
);
```

## State Flow

1. User opens the app → OnboardingPage is shown
2. User taps "Get Started" → Navigate to page 2
3. User taps "Continue" → Navigate to page 3
4. User taps "Continue" on last page → Navigate to HomePage
5. Onboarding is marked as completed

## Testing

The feature can be tested using:
- Widget tests for UI components
- BLoC tests for state management
- Integration tests for full flow

Example:
```dart
blocTest<OnboardingBloc, OnboardingState>(
  'emits updated index when ContinueButtonPressed is added',
  build: () => OnboardingBloc(),
  act: (bloc) => bloc.add(const OnboardingEvent.continueButtonPressed()),
  expect: () => [const OnboardingState(currentIndex: 1)],
);
```

