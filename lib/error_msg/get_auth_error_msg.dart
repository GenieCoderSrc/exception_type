import 'package:exception_type/constants/auth_failure_messages.dart';
import 'package:exception_type/constants/server_error_constants.dart';
import 'package:exception_type/failures/auth_failure.dart';

String mapAuthFailureToMessage(AuthFailureType failureType) {
  switch (failureType) {
    case AuthFailureType.unknown:
      return AuthFailureMessages.unknown;
    case AuthFailureType.unauthorised:
      return AuthFailureMessages.unauthorised;
    case AuthFailureType.permissionDenied:
      return ErrorConstants.permissionDenied;
    case AuthFailureType.networkRequestFailed:
      return AuthFailureMessages.networkRequestFailed;
    case AuthFailureType.requiresRecentLogin:
      return AuthFailureMessages.requiresRecentLogin;
    case AuthFailureType.weakPassword:
      return AuthFailureMessages.weakPassword;
    case AuthFailureType.emailAlreadyInUse:
      return AuthFailureMessages.emailAlreadyInUse;
    case AuthFailureType.phoneAlreadyInUse:
      return AuthFailureMessages.phoneAlreadyInUse;
    case AuthFailureType.userNotFound:
      return AuthFailureMessages.userNotFound;
    case AuthFailureType.wrongPassword:
      return AuthFailureMessages.wrongPassword;
    case AuthFailureType.wrongUsernamePassword:
      return AuthFailureMessages.wrongUsernamePassword;
    case AuthFailureType.tooManyRequests:
      return AuthFailureMessages.tooManyRequests;
    case AuthFailureType.credentialAlreadyInUse:
      return AuthFailureMessages.credentialAlreadyInUse;
    case AuthFailureType.invalidVerificationCode:
      return AuthFailureMessages.invalidVerificationCode;
  }
}
