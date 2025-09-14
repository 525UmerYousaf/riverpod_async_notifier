# Flutter Riverpod AsyncNotifier Demo

<div align="center">
  <img src="images/App Preview.jpg" alt="App Preview" width="300">
</div>

A clean architecture demonstration of Flutter's Riverpod AsyncNotifier pattern for state management with asynchronous operations.

## 🎯 Purpose

This repository serves as a reference implementation showcasing:
- **Riverpod AsyncNotifier** pattern for async state management
- **Clean Architecture** principles in Flutter
- **Separation of concerns** with proper layering
- **Error handling** and loading states
- **Professional Flutter project structure**

## 🏗️ Architecture Overview

```
lib/
├── core/
│   ├── constants/
│   │   └── app_constants.dart
│   ├── errors/
│   │   └── exceptions.dart
│   └── network/
│       └── http_client.dart
├── data/
│   ├── datasources/
│   │   └── word_remote_datasource.dart
│   └── repositories/
│       └── word_repository_impl.dart
├── domain/
│   ├── entities/
│   │   └── word_entity.dart
│   ├── repositories/
│   │   └── word_repository.dart
│   └── usecases/
│       └── get_random_word_usecase.dart
├── presentation/
│   ├── controllers/
│   │   └── word_controller.dart
│   ├── screens/
│   │   └── word_screen.dart
│   └── widgets/
│       ├── error_widget.dart
│       ├── loading_widget.dart
│       └── word_display_widget.dart
└── main.dart
```

## 🚀 Key Features

- **AsyncNotifier Pattern**: Demonstrates proper usage of Riverpod's AsyncNotifier for managing async state
- **Clean Architecture**: Follows Uncle Bob's clean architecture principles
- **Dependency Injection**: Uses Riverpod providers for dependency injection
- **Error Handling**: Comprehensive error handling with custom exceptions
- **Loading States**: Proper loading state management
- **Testable Code**: Structure designed for easy unit testing

## 🔧 Core Concepts Demonstrated

### 1. AsyncNotifier Implementation
```dart
@riverpod
class WordController extends _$WordController {
  @override
  FutureOr<String> build() async {
    return await _getRandomWord();
  }
  
  // Methods for state manipulation...
}
```

### 2. Clean Architecture Layers

#### Domain Layer
- **Entities**: Core business objects (`WordEntity`)
- **Repositories**: Abstract interfaces (`WordRepository`)
- **Use Cases**: Business logic (`GetRandomWordUseCase`)

#### Data Layer
- **Data Sources**: External API communication (`WordRemoteDataSource`)
- **Repository Implementation**: Concrete repository implementation

#### Presentation Layer
- **Controllers**: Riverpod AsyncNotifier controllers
- **Screens**: UI screens
- **Widgets**: Reusable UI components

## 📱 What the App Does

1. **Fetches Random Words**: Uses a public API to get random words
2. **Loading States**: Shows loading indicators during API calls
3. **Error Handling**: Displays appropriate error messages
4. **State Management**: Demonstrates async state management with Riverpod
5. **Clean UI**: Simple, focused interface for learning purposes

## 🛠️ Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  flutter_riverpod: ^2.4.9
  riverpod_annotation: ^2.3.3
  http: ^1.1.2
  
dev_dependencies:
  flutter_test:
    sdk: flutter
  riverpod_generator: ^2.3.9
  build_runner: ^2.4.7
```

## 🏃‍♂️ Getting Started

1. **Clone the repository**
   ```bash
   git clone <your-repo-url>
   cd riverpod_asyncnotifier_demo
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Generate Riverpod code**
   ```bash
   dart run build_runner build
   ```

4. **Run the app**
   ```bash
   flutter run
   ```

## 🎓 Learning Outcomes

After studying this codebase, you'll understand:

- How to implement **AsyncNotifier** pattern in Riverpod
- **Clean Architecture** principles in Flutter applications
- Proper **separation of concerns** and **dependency injection**
- **Error handling** strategies in async operations
- **State management** for loading, success, and error states
- **Professional project structure** and organization

## 🔄 State Flow

1. **Initial State**: App starts → AsyncNotifier build() called → Loading state
2. **Success State**: API call succeeds → Data state with random word
3. **Error State**: API call fails → Error state with exception
4. **User Actions**:
   - **Get New Word**: Triggers new API call with loading state
   - **Clear Word**: Sets empty state immediately

## 📊 AsyncNotifier Benefits

- **Automatic caching** of async results
- **Built-in loading/error states** with `AsyncValue`
- **Reactive UI updates** when state changes
- **Simplified async state management**
- **Better error handling** compared to regular notifiers

## 🧪 Testing Strategy

The clean architecture makes testing straightforward:
- **Unit tests** for use cases and repositories
- **Widget tests** for UI components
- **Integration tests** for complete user flows

## 🤝 Contributing

This is a learning repository. Feel free to:
- Report issues or suggest improvements
- Add more examples of AsyncNotifier patterns
- Enhance the documentation

## 📚 References

- [Riverpod Documentation](https://riverpod.dev/)
- [Clean Architecture by Uncle Bob](https://blog.cleancoder.com/uncle-bob/2012/08/13/the-clean-architecture.html)
- [Flutter State Management](https://docs.flutter.dev/development/data-and-backend/state-mgmt)

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
