# Register User

A Flutter application for user registration with address management. This app allows users to sign up by providing personal information and multiple addresses through a multi-step form process.

## Features

- User registration with personal details (name, lastname, birthdate)
- Multi-step form navigation using PageView
- Address management with location selection
- Local database storage using SQLite
- JSON serialization for data models
- GetX for state management and routing
- Support for multiple addresses per user

## Prerequisites

- Flutter SDK (^3.11.0-57.0.dev)
- Dart SDK (compatible with Flutter)

## Getting Started

### Installation

1. Clone the repository:
   ```sh
   git clone <repository-url>
   cd register_user
   ```

2. Install dependencies:
   ```sh
   flutter pub get
   ```

3. Generate code for JSON serialization:
   ```sh
   dart run build_runner build --delete-conflicting-outputs
   ```

   The flag `--delete-conflicting-outputs` is recommended to resolve conflicts with existing generated files.

### Running the App

To run the app on a connected device or emulator:

```sh
flutter run
```

### Building the App

To build for different platforms:

- Android APK:
  ```sh
  flutter build apk
  ```

- iOS (on macOS):
  ```sh
  flutter build ios
  ```

- Web:
  ```sh
  flutter build web
  ```

## Architecture

The app uses a clean architecture approach with platform-specific implementations:

- **Conditional Imports**: Services use Dart's conditional imports to load platform-specific repository implementations:
  - `app.dart` for mobile and desktop platforms (using SQLite)
  - `web.dart` for web platform (using local storage)
- **Repository Pattern**: Data access is abstracted through repositories
- **Service Layer**: Business logic is encapsulated in services

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── routes/
│   ├── app_pages.dart        # Route definitions
│   └── app_routes.dart       # Route constants
└── user/
    ├── tools.dart              # Utility functions
    ├── models/                 # Data models (User, Address)
    │   ├── address.dart
    │   ├── address.g.dart
    │   ├── user.dart
    │   └── user.g.dart
    ├── page/                   # UI pages
    │   ├── detail.dart         # User detail page
    │   ├── list.dart           # User list page
    │   ├── sign_up.dart        # Sign up page
    │   └── success.dart        # Success page
    ├── repositories/           # Data access layer with platform-specific impls
    │   ├── address/
    │   │   ├── app.dart
    │   │   ├── base.dart
    │   │   └── web.dart
    │   └── user/
    │       ├── app.dart        # Mobile/desktop user repository (SQLite)
    │       ├── base.dart       # Repository interface
    │       └── web.dart        # Web user repository (Indexeddb)
    ├── services/               # Business logic services with conditional imports
    │   ├── address_service.dart
    │   └── user_service.dart
    └── ui/                     # Reusable UI components
        ├── item.dart
        ├── section.dart
        └── form/
```

## Dependencies

- **get**: State management and routing
- **uuid**: Unique identifier generation
- **sqlite3**: SQLite database bindings
- **sqlite3_flutter_libs**: Platform-specific SQLite3 libraries
- **path_provider**: File system paths
- **cupertino_icons**: iOS style icons
- **flutter_localizations**: Localization support
- **intl**: Internationalization and localization

### Dev Dependencies

- **build_runner**: Code generation
- **json_serializable**: JSON serialization generation
- **flutter_lints**: Dart linting rules
- **flutter_test**: Flutter testing framework

## Testing

Run tests with:
```sh
flutter test
```

## Future Improvements

- **Implement Web Storage**: Implement `localStorage` or `IndexedDB` for the web platform in `UserRepository`.
- **Add Comprehensive Testing**: Add unit and widget tests for `UserListPage` and `UserListController`.
- **Improve Error Handling**: Implement better error handling and user feedback mechanisms.
- **Implement Pagination**: Add pagination or infinite scrolling for the user list.
- **Create User Detail Page**: Implement the user detail page.
- **Refactor `SignupUserPage`**: Break down the `SignupUserPage` into smaller widgets.
- **Centralize Constants**: Centralize string and numerical constants.

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Run tests
5. Submit a pull request

## License

This project is private and not intended for publication.