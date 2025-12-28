# PlantApp - Flutter Developer Case Study

A Flutter mobile application for plant identification and care, built as a case study demonstrating Clean Architecture, BLoC state management, and modern Flutter development practices.

## 📝 Dev Notes

> - **Dependency Injection**: Due to time constraints, dependency injection with was not fully implemented. Manual DI is used in current implementation.
> - **Design System Refactoring**: I could not complete all design elements due to time limitations. The current visual state does not fully satisfy my personal standards.
> - **Documentation**: This README was initially generated with AI assistance and then reviewed and edited by the developer to ensure accuracy and completeness.
> - **Git Workflow**: To maintain a clean repository structure, I deleted feature branches after merging them into `main`. The full development process and branching history can be viewed in the **Commit History**

## 📋 Project Overview

PlantApp allows users to identify plants through photos and access care guides. This implementation focuses on the onboarding flow with pixel-perfect UI matching the provided Figma design.

## 🏗️ Architecture

This project follows **Clean Architecture** principles with clear separation of concerns:

```
lib/
├── core/                    # Shared resources
│   ├── constants/          # App-wide constants
│   ├── error/              # Error handling
│   ├── network/            # Network configuration
│   ├── router/             # Navigation
│   ├── theme/              # App theming
│   └── utils/              # Utility functions
├── features/               # Feature modules
│   ├── onboarding/
│   │   ├── data/          # Data sources, models, repository implementations
│   │   ├── domain/        # Entities, repository contracts, use cases
│   │   └── presentation/  # BLoC, pages, widgets
│   └── home/
└── shared/                 # Shared widgets and extensions
```

### Layer Responsibilities

- **Domain Layer**: Business logic and entities (framework-independent)
- **Data Layer**: Data sources and repository implementations
- **Presentation Layer**: UI and state management (BLoC pattern)

## 🔧 Tech Stack

### State Management
- **flutter_bloc** (^9.1.1) - BLoC pattern implementation
- **equatable** (^2.0.5) - Value equality

### Networking
- **dio** (^5.4.0) - HTTP client with interceptors

### Navigation
- **auto_route** (^10.3.0) - Declarative routing

### Code Generation
- **freezed** (^3.2.3) - Immutable data classes
- **json_serializable** (^6.11.2) - JSON parsing
- **build_runner** (^2.4.8) - Code generation runner

### Dependency Injection
- Manual dependency injection (planned: **get_it** & **injectable**)

### UI
- **google_fonts** (^6.1.0) - Custom fonts
- **flutter_svg** (^2.0.9) - SVG support
- **cached_network_image** (^3.3.0) - Image caching

### Testing
- **flutter_test** - Widget and unit testing
- **bloc_test** (^10.0.0) - BLoC testing utilities
- **mocktail** (^1.0.0) - Mocking framework

### Code Quality
- **flutter_lints** (^6.0.0) - Linting rules



