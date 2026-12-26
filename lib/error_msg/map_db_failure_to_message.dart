import 'package:exception_type/constants/db_failure_messages.dart';
import 'package:exception_type/constants/server_error_constants.dart';
import 'package:exception_type/failures/db_failure.dart';

String mapDbFailureToMessage(DbFailureType failureType) {
  switch (failureType) {
    case DbFailureType.permissionDenied:
      return ErrorConstants.permissionDenied;
    case DbFailureType.dataParsingFailure:
      return DbFailureMessages.dataParsingFailure;
    case DbFailureType.referenceNotExist:
      return DbFailureMessages.referenceNotExist;
    case DbFailureType.dataNotFound:
      return DbFailureMessages.dataNotFound;
    case DbFailureType.somethingWrong:
      return ErrorConstants.somethingWentWrong;
    case DbFailureType.connectionTimeout:
      return DbFailureMessages.connectionTimeout;
    case DbFailureType.operationCancelled:
      return DbFailureMessages.operationCancelled;
    case DbFailureType.invalidQuery:
      return DbFailureMessages.invalidQuery;
    case DbFailureType.invalidData:
      return DbFailureMessages.invalidData;
  }
}
