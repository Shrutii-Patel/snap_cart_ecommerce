/// Exception class for handling various platform-related errors.
class TPlatformException implements Exception {
  final String code;

  TPlatformException(this.code);

  String get message {
    switch (code) {
      case 'INVALID_LOGIN_CREDENTIALS':
        return 'Invalid login credentials. Please double-check your information.';
      case 'too-many-requests':
        return 'Too many requests. Please try again later.';
      case 'invalid-argument':
        return 'Invalid argument provided to the authentication method.';
      case 'invalid-password':
        return 'Incorrect password. Please try again.';
      case 'invalid-phone-number':
        return 'The provided phone number is invalid.';
      case 'operation-not-allowed':
        return 'The sign-in provider is disabled for your Firebase project.';
      case 'session-cookie-expired':
        return 'The Firebase session cookie has expired. Please sign in again.';
      case 'vid-already-exists':
        return 'The provided user ID is already in use by another user.';
      case 'sign_in_failed':
        return 'Sign-in failed. Please try again.';
      case 'network-request-failed':
        return 'Network request failed. Please check your internet connection.';
      case 'internal-error':
        return 'Internal error. Please try again later.';
      case 'invalid-verification-code':
        return 'Invalid verification code. Please enter a valid code.';
      case 'user-disabled':
        return 'This user account has been disabled. Please contact support.';
      case 'user-not-found':
        return 'No user found with the provided credentials.';
      case 'wrong-password':
        return 'The password is incorrect. Please try again.';
      case 'email-already-in-use':
        return 'This email is already associated with an account.';
      case 'weak-password':
        return 'The password is too weak. Please choose a stronger password.';
      case 'missing-email':
        return 'Email address is required.';
      case 'missing-password':
        return 'Password is required.';
      case 'captcha-check-failed':
        return 'Captcha verification failed. Please try again.';
      case 'invalid-email':
        return 'The email address is not valid.';
      case 'quota-exceeded':
        return 'You have exceeded the allowed quota. Try again later.';
      case 'timeout':
        return 'The request timed out. Please check your connection and try again.';
      case 'unauthorized-domain':
        return 'This request is from an unauthorized domain.';
      case 'recaptcha-not-supported':
        return 'reCAPTCHA is not supported on this device.';
      default:
        return 'An unexpected platform error occurred. Please try again.';
    }
  }
}
