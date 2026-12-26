# exception_type

A Dart package providing standardized failure messages and error handling classes for authentication, database operations, API failures, and more.

## Features
- Predefined error messages for various failure scenarios.
- Structured failure handling using custom failure classes.
- Auth error code mapping via `AuthFailure.fromCode` and `AuthFailureType.fromCode`.
- Easy mapping of failures to user-friendly messages.

## Installation
Add the following to your `pubspec.yaml`:

```yaml
dependencies:
  exception_type: ^0.1.1
```

Then run:

```sh
dart pub get
```

## Usage

### Importing the package
```dart
import 'package:exception_type/exception_type.dart';
```

### Mapping Auth Error Codes to `AuthFailure`
```dart
final AuthFailure failure = AuthFailure.fromCode('invalid-credential');
// AuthFailure(AuthFailureType.wrongUsernamePassword)

final AuthFailureType type = AuthFailureType.fromCode('too-many-requests');
// AuthFailureType.tooManyRequests
```

### Handling Authentication Failures
```dart
final String message = mapAuthFailureToMessage(AuthFailureType.wrongPassword);
// 'Incorrect password.'
```

### Handling Database Failures
```dart
final String message = mapDbFailureToMessage(DbFailureType.dataNotFound);
```

### Mapping Failures to Messages
```dart
final String message = mapFailureToMessage(
  AuthFailure.fromCode('user-not-found'),
);
// 'Please! Sign Up.'
```

## Contributing
Contributions are welcome! Please open an issue or submit a pull request on [GitHub](https://github.com/GenieCoderSrc/exception_type).

## License
This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
