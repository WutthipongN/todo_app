# Todo App

A Flutter todo application with Clean Architecture, BLoC pattern, and Freezed for code generation.

## Features

- Google Sign-In / Apple Sign-In
- Create, update, delete todos
- Filter todos by date
- Priority levels (low, medium, high)
- Local storage with SharedPreferences

## Tech Stack

- **State Management:** flutter_bloc
- **Code Generation:** freezed, json_serializable
- **Dependency Injection:** get_it
- **Functional Programming:** dartz (Either pattern)
- **Testing:** mocktail, bloc_test

## Prerequisites

- Flutter SDK 3.9.2+
- Dart SDK 3.9.2+

## Getting Started

### 1. Clone and install dependencies

```bash
git clone <repository-url>
cd todo_app
flutter pub get
```

### 2. Generate Freezed code

```bash
dart run build_runner build --delete-conflicting-outputs
```

Or watch for changes:

```bash
dart run build_runner watch --delete-conflicting-outputs
```

### 3. Run the app

```bash
# Run on connected device/emulator
flutter run

# Run on specific device
flutter run -d <device_id>

# Run in release mode
flutter run --release
```

### 4. Run tests

```bash
# Run all tests
flutter test

# Run with coverage
flutter test --coverage
```

### 5. Analyze code

```bash
flutter analyze
```

## Project Structure

```
lib/
├── main.dart
├── injection_container.dart
├── core/
│   ├── config/
│   ├── error/
│   ├── routes/
│   ├── theme/
│   ├── usecases/
│   └── widgets/
├── features/
│   ├── auth/
│   │   ├── data/
│   │   │   ├── datasources/
│   │   │   ├── models/
│   │   │   └── repositories/
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   ├── repositories/
│   │   │   └── usecases/
│   │   └── presentation/
│   │       ├── bloc/
│   │       └── pages/
│   └── todo/
│       ├── data/
│       ├── domain/
│       └── presentation/
└── util/
```

## Architecture

This project follows **Clean Architecture** with 3 layers:

1. **Presentation Layer** - UI, BLoC, Widgets
2. **Domain Layer** - Entities, Use Cases, Repository interfaces
3. **Data Layer** - Models, Data Sources, Repository implementations
