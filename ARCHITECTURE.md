# AARKA Web - Architecture Documentation

This document describes the architecture, design patterns, and structure of the AARKA web application.

## 📋 Table of Contents

1. [Architecture Overview](#architecture-overview)
2. [Project Structure](#project-structure)
3. [State Management](#state-management)
4. [Dependency Injection](#dependency-injection)
5. [Routing](#routing)
6. [Design Patterns](#design-patterns)
7. [Data Flow](#data-flow)
8. [Code Generation](#code-generation)

## Architecture Overview

The AARKA web application follows **Clean Architecture** principles with a clear separation of concerns:

```
┌─────────────────────────────────────────────────┐
│            Presentation Layer                    │
│  (UI Components, Pages, BLoC/Cubit)             │
├─────────────────────────────────────────────────┤
│            Domain Layer                          │
│  (Business Logic, Use Cases)                     │
├─────────────────────────────────────────────────┤
│            Data Layer                            │
│  (Services, API, Repositories)                   │
└─────────────────────────────────────────────────┘
```

### Key Architectural Decisions

- **BLoC Pattern** for state management
- **Get_it + Injectable** for dependency injection
- **Go Router** for declarative routing
- **Freezed** for immutable state classes
- **Dio** for HTTP networking
- **Firebase** for backend and hosting

## Project Structure

```
lib/
├── main.dart                      # Application entry point
│
├── core/                          # Core features and pages
│   ├── app_bloc.dart              # Global app state (theme)
│   ├── app_bloc.freezed.dart      # Generated freezed file
│   ├── packages_page.dart         # Packages/Services page
│   │
│   ├── about/                     # About page feature
│   │   └── about_page.dart        # About page UI
│   │
│   ├── commons/                   # Shared components
│   │   └── router.dart            # App routing configuration
│   │
│   ├── contact/                   # Contact page feature
│   │   ├── contact_page.dart      # Contact page UI
│   │   └── contact_page_bloc.dart # Contact form logic
│   │
│   └── home/                      # Home page feature
│       └── presentation/
│           ├── home_page.dart     # Home page UI
│           └── home/
│               └── home_bloc.dart # Home page logic
│
├── di/                            # Dependency Injection
│   ├── injection.dart             # DI configuration
│   └── injection.config.dart      # Generated DI config
│
├── resources/                     # App-wide resources
│   ├── app_assets.dart            # Asset paths
│   ├── app_constants.dart         # Design constants
│   ├── app_theme.dart             # Theme configuration
│   └── constants/                 # Additional constants
│
├── services/                      # Services layer
│   └── api_service.dart           # API communication
│
└── utils/                         # Utility functions
    ├── size_helpers.dart          # Responsive size helpers
    ├── url_launcher_helpers.dart  # URL launching utilities
    └── validations.dart           # Form validations
```

## State Management

### BLoC Pattern

The application uses **flutter_bloc** for state management following the BLoC (Business Logic Component) pattern.

#### BLoC Structure

```dart
// Event
abstract class AppEvent {}
class ToggleTheme extends AppEvent {}

// State
@freezed
class AppState with _$AppState {
  const factory AppState({
    required bool isDarkMode,
  }) = _AppState;
}

// BLoC
class AppBloc extends Bloc<AppEvent, AppState> {
  AppBloc() : super(AppState(isDarkMode: false)) {
    on<ToggleTheme>(_onToggleTheme);
  }
}
```

#### Global BLoCs

1. **AppBloc** - Manages global app state (theme)
   - Events: Theme toggle
   - State: Dark mode flag

2. **HomeBloc** - Manages home page state
   - Events: Initialization
   - State: Home page data

3. **ContactPageBloc** - Manages contact form
   - Events: Form submission
   - State: Form status, validation

### BLoC Providers

BLoCs are provided at the root level in `main.dart`:

```dart
MultiBlocProvider(
  providers: [
    BlocProvider<AppBloc>(create: (_) => getIt<AppBloc>()),
    BlocProvider<HomeBloc>(create: (_) => getIt<HomeBloc>()..add(InitEvent())),
    BlocProvider<ContactPageBloc>(create: (_) => getIt<ContactPageBloc>()),
  ],
  child: App(),
)
```

## Dependency Injection

### Get_it + Injectable

The project uses **get_it** for service location and **injectable** for code generation.

#### Configuration

```dart
// di/injection.dart
final getIt = GetIt.instance;

@InjectableInit()
Future<void> configureDependencies() async {
  await getIt.init();
}
```

#### Injectable Services

```dart
// Example service
@injectable
class ApiService {
  final Dio dio;
  
  ApiService(this.dio);
}

// Example BLoC
@injectable
class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final ApiService apiService;
  
  HomeBloc(this.apiService) : super(HomeInitial());
}
```

#### Registration Types

- `@injectable` - Standard registration
- `@lazySingleton` - Lazy singleton
- `@singleton` - Eager singleton

## Routing

### Go Router Configuration

The app uses **go_router** for declarative routing:

```dart
final router = GoRouter(
  routes: [
    GoRoute(path: '/', builder: (context, state) => const HomePage()),
    GoRoute(path: '/about', builder: (context, state) => const AboutPage()),
    GoRoute(path: '/contact', builder: (context, state) => const ContactPage()),
    GoRoute(path: '/packages', builder: (context, state) => const PackagesPage()),
  ],
);
```

### Route Structure

| Route       | Page          | Description              |
|-------------|---------------|--------------------------|
| `/`         | HomePage      | Landing/Home page        |
| `/about`    | AboutPage     | Company information      |
| `/contact`  | ContactPage   | Contact form             |
| `/packages` | PackagesPage  | Services and packages    |

### URL Strategy

The app uses `PathUrlStrategy` for clean URLs without hash (#):

```dart
setUrlStrategy(PathUrlStrategy());
```

## Design Patterns

### 1. Repository Pattern

Services act as repositories for data access:

```dart
class ApiService {
  Future<Result> submitContactForm(Map<String, dynamic> data) {
    // API call implementation
  }
}
```

### 2. Factory Pattern

Used with Freezed for state creation:

```dart
@freezed
class AppState with _$AppState {
  const factory AppState({
    required bool isDarkMode,
  }) = _AppState;
}
```

### 3. Provider Pattern

BLoC providers supply dependencies to widget tree:

```dart
BlocProvider<AppBloc>(
  create: (context) => getIt<AppBloc>(),
  child: MyApp(),
)
```

### 4. Singleton Pattern

Services are registered as singletons:

```dart
@lazySingleton
class ApiService { }
```

## Data Flow

### Contact Form Submission Flow

```
┌──────────────┐
│   UI Layer   │
│ (ContactPage)│
└──────┬───────┘
       │ User submits form
       ▼
┌──────────────────┐
│  Presentation    │
│(ContactPageBloc) │
└──────┬───────────┘
       │ Dispatch SubmitForm event
       ▼
┌──────────────┐
│ Domain Logic │
│(Validation)  │
└──────┬───────┘
       │ Valid data
       ▼
┌──────────────┐
│  Data Layer  │
│(ApiService)  │
└──────┬───────┘
       │ HTTP POST
       ▼
┌──────────────────┐
│   Firebase       │
│ Cloud Functions  │
└──────┬───────────┘
       │ Response
       ▼
┌──────────────┐
│  UI Update   │
│(Success/Error)│
└──────────────┘
```

### State Update Flow

```
Event → BLoC → State → UI
  ↑                    │
  └────────────────────┘
     User Interaction
```

## Code Generation

### Files Generated

1. **Freezed** - Immutable state classes
   - Pattern: `*.freezed.dart`
   - Usage: State classes, events

2. **Injectable** - Dependency injection
   - Pattern: `injection.config.dart`
   - Usage: Service registration

### Code Generation Commands

```bash
# Generate once
flutter pub run build_runner build --delete-conflicting-outputs

# Watch mode (auto-regenerate)
flutter pub run build_runner watch --delete-conflicting-outputs

# Clean and rebuild
flutter pub run build_runner clean
flutter pub run build_runner build --delete-conflicting-outputs
```

## Design System

### App Constants

Centralized design tokens in `lib/resources/app_constants.dart`:

- **Spacing**: XS (4px) to XXL (48px)
- **Border Radius**: SM (4px) to XL (24px)
- **Animation Durations**: Fast (200ms) to Slow (500ms)
- **Icon Sizes**: Extra Small to Large
- **Breakpoints**: Mobile, Tablet, Desktop

### Theme System

Using **flex_color_scheme** with Deep Blue scheme:

```dart
theme: FlexThemeData.light(scheme: FlexScheme.deepBlue),
darkTheme: FlexThemeData.dark(scheme: FlexScheme.deepBlue),
```

## Performance Considerations

1. **Code Splitting** - Future routes can be lazy-loaded
2. **Image Optimization** - Assets optimized for web
3. **State Rebuilds** - BLoC `buildWhen` prevents unnecessary rebuilds
4. **Dependency Injection** - Lazy singletons reduce memory usage

## Security Considerations

1. **API Base URL** - Configured via constants
2. **CORS** - Handled by Firebase Cloud Functions
3. **Form Validation** - Client-side validation in BLoC
4. **Environment Config** - Separate dev/prod configurations possible

## Scalability

The architecture supports:

- ✅ Adding new pages (create feature folder + route)
- ✅ Adding new services (create + @injectable)
- ✅ Adding new BLoCs (create + register in providers)
- ✅ Feature modules (organize by feature in core/)
- ✅ Multiple environments (configure in constants)

## Testing Strategy

Recommended testing approach:

- **Unit Tests** - BLoCs, Services, Utils
- **Widget Tests** - Individual pages and components
- **Integration Tests** - Full user flows

---

**Architecture Version**: 1.0  
**Last Updated**: December 2025
