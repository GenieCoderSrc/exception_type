// example/main.dart

import 'package:exception_type/exception_type.dart';

void main() {
  // Example: Handling Authentication Failure
  final AuthFailure authFailure = AuthFailure(AuthFailureType.wrongPassword);
  print('Auth Failure: ${mapAuthFailureToMessage(authFailure.failureType)}');

  // Example: Handling Database Failure
  final DbFailure dbFailure = DbFailure(DbFailureType.dataNotFound);
  print('DB Failure: ${mapDbFailureToMessage(dbFailure.failureType)}');

  // Example: Handling API / Server Failure
  final ApiFailure apiFailure = ApiFailure(ApiFailureType.unauthorised);
  print('API Failure: ${getServerErrorMsg(apiFailure.apiFailureType)}');

  // Example: General Failure Handling
  final IFailure failure = AuthFailure(AuthFailureType.networkRequestFailed);
  print('General Failure: ${mapFailureToMessage(failure)}');
}
