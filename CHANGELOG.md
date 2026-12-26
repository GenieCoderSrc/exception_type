# Changelog

All notable changes to this project will be documented in this file.

## 0.1.1

### Dec 27, 2026

### ✨ Added

- Added `AuthFailureType.fromCode(String code)` and `AuthFailure.fromCode(String code)` to map auth error codes (e.g. `FirebaseAuthException.code`) to `AuthFailureType` / `AuthFailure` without introducing a `firebase_auth` dependency.

## 0.1.0

### Dec 26, 2026

### 🔧 Changed

- Refactored error message constants to follow DRY and SRP:
  - Added private constructors to `AuthFailureMessages` and `DbFailureMessages`.
  - Moved `permissionDeniedForever` into new `LocationErrorMessages` class.
  - Removed duplicate `permissionDenied` from `AuthFailureMessages` and `DbFailureMessages` (reusing `ErrorConstants.permissionDenied`).
  - Removed duplicate `somethingWrong` from `DbFailureMessages` (reusing `ErrorConstants.somethingWentWrong`).
  - Removed duplicate `wrongUsernamePassword` and unused UI label constants (`username`, `password`, `signIn`, `logout`, `enterPassword`, `guestSignIn`) from `ErrorConstants`.
  - Renamed `ErrorConstants.CACHE_FAILURE_MESSAGE` to `ErrorConstants.cacheFailureMessage`, `ErrorConstants.SERVER_FAILURE_MESSAGE` to `ErrorConstants.serverFailureMessage`, and `ErrorConstants.sangatNotExist` to `ErrorConstants.resourceNotExist`.
- Removed dead commented-out `getAuthErrorMsg` function from `get_auth_error_msg.dart`.
- Exported `map_db_failure_to_message.dart` from `exception_type.dart`.
- Updated `example/main.dart` to use the package's exported mapper functions directly.

### 🐛 Fixed

- Made `getServerErrorMsg` exhaustive over `ApiFailureType` so `ApiFailureType.unauthorised` returns `AuthFailureMessages.unauthorised`, `ApiFailureType.permissionDenied` returns `ErrorConstants.permissionDenied`, and `ApiFailureType.api` returns `ErrorConstants.serverFailureMessage` instead of falling through to `wrongUsernamePassword`.
- Fixed `mapFailureToMessage` to pattern match directly on `failure` instead of `failure.runtimeType`, added handling for `ApiFailure` and `LocationError`, and mapped `ServerFailure`, `CacheFailure`, `FirebaseAuthFailure`, and `DynamicLinkError` to their proper constants.

## 0.0.6

### Sep 30, 2026

### ✨ Updated

- Updated `equatable: ^3.0.0`

## 0.0.5


### Jun 15, 2026

### ✨ Updated

- Updated `equatable: ^2.0.8`

## 0.0.4

### Aug 22, 2025

### ✨ Updated

- Updated Dart sdk to 3.9.0
- Removed flutter_lints

## 0.0.3

- added example file

## 0.0.2

- Added predefined authentication failure messages.
- Added database failure messages.
- Implemented structured failure handling with custom failure classes.
- Provided utility functions to map failures to human-readable messages.
- Included general failure handling for API, network, and input validation errors.
- Created an example file demonstrating usage of the package.

## 0.0.1

- Initial Release

