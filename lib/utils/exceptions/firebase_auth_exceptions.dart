// custom exceptions class to handle firebase auth- related errors
class TFirebaseAuthException implements Exception{
//   error code related to exception
  final String code;

  // constructor that takes an error code
  TFirebaseAuthException(this.code);

  // Get the corresponding error msg based on error code
  String get message{
    switch (code){
      case 'email-already-in-use':
        return "Email address already registered. Jaribu ingine.";
      case 'invalid-email':
        return "Email address provided is invalid. Enter a valid email.";
      case 'weak-password':
        return "The password is too weak. Choose a stronger password.";
      case 'user-disabled':
        return "User account is disabled. Contact support for assistance";
      case 'user-not-found':
        return "Invalid login details. User not found";
      case 'wrong-password':
        return "Incorrect password.Check your password and try again";
      case 'invalid-verification-code':
        return "Invalid verification code. Enter a valid code";
      case 'invalid-verification-id':
        return "Invalid verification ID. Request a new verification code";
      case 'quota-exceeded':
        return "Quota exceeded. Please try again later";
      default:
        return "An unknown error occurred. Please try again.";

    }
  }
}