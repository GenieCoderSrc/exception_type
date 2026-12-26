import '../i_errors/i_failure.dart';

class AuthFailure extends IFailure {
  final AuthFailureType failureType;

  const AuthFailure(this.failureType);

  factory AuthFailure.fromCode(String code) =>
      AuthFailure(AuthFailureType.fromCode(code));

  @override
  List<Object> get props => <Object>[failureType];
}

enum AuthFailureType {
  unknown,
  unauthorised,
  permissionDenied,
  networkRequestFailed,
  requiresRecentLogin,
  weakPassword,
  emailAlreadyInUse,
  phoneAlreadyInUse,
  userNotFound,
  wrongPassword,
  wrongUsernamePassword,
  tooManyRequests,
  credentialAlreadyInUse,
  invalidVerificationCode;

  static AuthFailureType fromCode(String code) {
    switch (code) {
      case 'user-not-found':
        return AuthFailureType.userNotFound;
      case 'wrong-password':
        return AuthFailureType.wrongPassword;
      case 'invalid-credential':
      case 'invalid-email':
        return AuthFailureType.wrongUsernamePassword;
      case 'too-many-requests':
        return AuthFailureType.tooManyRequests;
      case 'network-request-failed':
        return AuthFailureType.networkRequestFailed;
      case 'email-already-in-use':
        return AuthFailureType.emailAlreadyInUse;
      case 'weak-password':
        return AuthFailureType.weakPassword;
      case 'requires-recent-login':
        return AuthFailureType.requiresRecentLogin;
      case 'credential-already-in-use':
        return AuthFailureType.credentialAlreadyInUse;
      case 'invalid-verification-code':
        return AuthFailureType.invalidVerificationCode;
      case 'permission-denied':
        return AuthFailureType.permissionDenied;
      default:
        return AuthFailureType.unknown;
    }
  }
}
