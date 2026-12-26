import 'package:exception_type/constants/auth_failure_messages.dart';
import 'package:exception_type/constants/db_failure_messages.dart';
import 'package:exception_type/constants/location_error_messages.dart';
import 'package:exception_type/constants/server_error_constants.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('mapAuthFailureToMessage', () {
    test('maps every AuthFailureType to its expected message', () {
      expect(
        mapAuthFailureToMessage(AuthFailureType.unknown),
        AuthFailureMessages.unknown,
      );
      expect(
        mapAuthFailureToMessage(AuthFailureType.unauthorised),
        AuthFailureMessages.unauthorised,
      );
      expect(
        mapAuthFailureToMessage(AuthFailureType.permissionDenied),
        ErrorConstants.permissionDenied,
      );
      expect(
        mapAuthFailureToMessage(AuthFailureType.networkRequestFailed),
        AuthFailureMessages.networkRequestFailed,
      );
      expect(
        mapAuthFailureToMessage(AuthFailureType.requiresRecentLogin),
        AuthFailureMessages.requiresRecentLogin,
      );
      expect(
        mapAuthFailureToMessage(AuthFailureType.weakPassword),
        AuthFailureMessages.weakPassword,
      );
      expect(
        mapAuthFailureToMessage(AuthFailureType.emailAlreadyInUse),
        AuthFailureMessages.emailAlreadyInUse,
      );
      expect(
        mapAuthFailureToMessage(AuthFailureType.phoneAlreadyInUse),
        AuthFailureMessages.phoneAlreadyInUse,
      );
      expect(
        mapAuthFailureToMessage(AuthFailureType.userNotFound),
        AuthFailureMessages.userNotFound,
      );
      expect(
        mapAuthFailureToMessage(AuthFailureType.wrongPassword),
        AuthFailureMessages.wrongPassword,
      );
      expect(
        mapAuthFailureToMessage(AuthFailureType.wrongUsernamePassword),
        AuthFailureMessages.wrongUsernamePassword,
      );
      expect(
        mapAuthFailureToMessage(AuthFailureType.tooManyRequests),
        AuthFailureMessages.tooManyRequests,
      );
      expect(
        mapAuthFailureToMessage(AuthFailureType.credentialAlreadyInUse),
        AuthFailureMessages.credentialAlreadyInUse,
      );
      expect(
        mapAuthFailureToMessage(AuthFailureType.invalidVerificationCode),
        AuthFailureMessages.invalidVerificationCode,
      );
    });
  });

  group('getServerErrorMsg', () {
    test('maps every ApiFailureType to its expected message', () {
      expect(
        getServerErrorMsg(ApiFailureType.network),
        ErrorConstants.noNetwork,
      );
      expect(
        getServerErrorMsg(ApiFailureType.api),
        ErrorConstants.serverFailureMessage,
      );
      expect(
        getServerErrorMsg(ApiFailureType.database),
        ErrorConstants.somethingWentWrong,
      );
      expect(
        getServerErrorMsg(ApiFailureType.unauthorised),
        AuthFailureMessages.unauthorised,
      );
      expect(
        getServerErrorMsg(ApiFailureType.sessionDenied),
        ErrorConstants.sessionDenied,
      );
      expect(
        getServerErrorMsg(ApiFailureType.permissionDenied),
        ErrorConstants.permissionDenied,
      );
    });
  });

  group('mapDbFailureToMessage', () {
    test('maps every DbFailureType to its expected message', () {
      expect(
        mapDbFailureToMessage(DbFailureType.permissionDenied),
        ErrorConstants.permissionDenied,
      );
      expect(
        mapDbFailureToMessage(DbFailureType.dataParsingFailure),
        DbFailureMessages.dataParsingFailure,
      );
      expect(
        mapDbFailureToMessage(DbFailureType.referenceNotExist),
        DbFailureMessages.referenceNotExist,
      );
      expect(
        mapDbFailureToMessage(DbFailureType.dataNotFound),
        DbFailureMessages.dataNotFound,
      );
      expect(
        mapDbFailureToMessage(DbFailureType.somethingWrong),
        ErrorConstants.somethingWentWrong,
      );
      expect(
        mapDbFailureToMessage(DbFailureType.connectionTimeout),
        DbFailureMessages.connectionTimeout,
      );
      expect(
        mapDbFailureToMessage(DbFailureType.operationCancelled),
        DbFailureMessages.operationCancelled,
      );
      expect(
        mapDbFailureToMessage(DbFailureType.invalidQuery),
        DbFailureMessages.invalidQuery,
      );
      expect(
        mapDbFailureToMessage(DbFailureType.invalidData),
        DbFailureMessages.invalidData,
      );
    });
  });

  group('getLocationErrorMsg', () {
    test('maps every LocationErrorType to its expected message', () {
      expect(
        getLocationErrorMsg(LocationErrorType.permissionDenied),
        ErrorConstants.permissionDenied,
      );
      expect(
        getLocationErrorMsg(LocationErrorType.permissionDeniedForever),
        LocationErrorMessages.permissionDeniedForever,
      );
    });
  });

  group('mapFailureToMessage', () {
    test('maps concrete IFailure instances correctly', () {
      expect(
        mapFailureToMessage(const AuthFailure(AuthFailureType.wrongPassword)),
        AuthFailureMessages.wrongPassword,
      );
      expect(
        mapFailureToMessage(const DbFailure(DbFailureType.dataNotFound)),
        DbFailureMessages.dataNotFound,
      );
      expect(
        mapFailureToMessage(const ApiFailure(ApiFailureType.unauthorised)),
        AuthFailureMessages.unauthorised,
      );
      expect(
        mapFailureToMessage(
          const LocationError(LocationErrorType.permissionDeniedForever),
        ),
        LocationErrorMessages.permissionDeniedForever,
      );
      expect(
        mapFailureToMessage(ServerFailure()),
        ErrorConstants.serverFailureMessage,
      );
      expect(
        mapFailureToMessage(CacheFailure()),
        ErrorConstants.cacheFailureMessage,
      );
      expect(
        mapFailureToMessage(FirebaseAuthFailure()),
        AuthFailureMessages.wrongUsernamePassword,
      );
      expect(
        mapFailureToMessage(
          const DynamicLinkError(DynamicLinkErrorType.urlNotFound),
        ),
        ErrorConstants.resourceNotExist,
      );
      expect(
        mapFailureToMessage(GenericFailure()),
        ErrorConstants.somethingWentWrong,
      );
    });
  });
}
