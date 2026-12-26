import 'package:exception_type/constants/auth_failure_messages.dart';
import 'package:exception_type/constants/server_error_constants.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';

String mapFailureToMessage(IFailure failure) {
  debugPrint(
    'MapFailureToMsg | mapFailureToMessage | failure: ${failure.props}',
  );
  switch (failure) {
    case AuthFailure():
      return mapAuthFailureToMessage(failure.failureType);
    case DbFailure():
      return mapDbFailureToMessage(failure.failureType);
    case ApiFailure():
      return getServerErrorMsg(failure.apiFailureType);
    case LocationError():
      return getLocationErrorMsg(failure.locationErrorType);
    case ServerFailure():
      return ErrorConstants.serverFailureMessage;
    case CacheFailure():
      return ErrorConstants.cacheFailureMessage;
    case FirebaseAuthFailure():
      return AuthFailureMessages.wrongUsernamePassword;
    case DynamicLinkError():
      return ErrorConstants.resourceNotExist;
    default:
      return ErrorConstants.somethingWentWrong;
  }
}
