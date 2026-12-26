import 'package:exception_type/constants/auth_failure_messages.dart';
import 'package:exception_type/constants/server_error_constants.dart';
import 'package:exception_type/failures/api_failure.dart';

String getServerErrorMsg(ApiFailureType appErrorType) {
  switch (appErrorType) {
    case ApiFailureType.network:
      return ErrorConstants.noNetwork;
    case ApiFailureType.api:
      return ErrorConstants.serverFailureMessage;
    case ApiFailureType.database:
      return ErrorConstants.somethingWentWrong;
    case ApiFailureType.unauthorised:
      return AuthFailureMessages.unauthorised;
    case ApiFailureType.sessionDenied:
      return ErrorConstants.sessionDenied;
    case ApiFailureType.permissionDenied:
      return ErrorConstants.permissionDenied;
  }
}
