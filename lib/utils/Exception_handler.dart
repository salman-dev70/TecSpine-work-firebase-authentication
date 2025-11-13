class ExceptionHandler {
  // Firebase Auth Errors
  static String handleAuthException(String error) {
    if (error.contains('email-already-in-use')) {
      return 'This email is already registered. Please use a different email.';
    } else if (error.contains('invalid-email')) {
      return 'Invalid email address format.';
    } else if (error.contains('weak-password')) {
      return 'Password should be at least 6 characters long.';
    } else if (error.contains('user-not-found')) {
      return 'No account found with this email. Please sign up first.';
    } else if (error.contains('wrong-password')) {
      return 'Incorrect password. Please try again.';
    } else if (error.contains('user-disabled')) {
      return 'This account has been disabled. Please contact support.';
    } else if (error.contains('too-many-requests')) {
      return 'Too many login attempts. Please try again later.';
    } else if (error.contains('operation-not-allowed')) {
      return 'Email/password sign-in is not enabled. Please contact support.';
    } else if (error.contains('network-request-failed')) {
      return 'Network error. Please check your internet connection.';
    } else if (error.contains('requires-recent-login')) {
      return 'This operation requires recent authentication. Please log in again.';
    }
    // Firebase Firestore Errors
    else if (error.contains('permission-denied')) {
      return 'You do not have permission to perform this action.';
    } else if (error.contains('not-found')) {
      return 'Requested data not found.';
    } else if (error.contains('already-exists')) {
      return 'This data already exists.';
    } else if (error.contains('resource-exhausted')) {
      return 'Resource limit exceeded. Please try again later.';
    } else if (error.contains('failed-precondition')) {
      return 'Operation failed due to precondition.';
    } else if (error.contains('aborted')) {
      return 'Operation was aborted.';
    } else if (error.contains('out-of-range')) {
      return 'Operation out of valid range.';
    } else if (error.contains('unimplemented')) {
      return 'This operation is not implemented.';
    } else if (error.contains('internal')) {
      return 'Internal error occurred. Please try again.';
    } else if (error.contains('unavailable')) {
      return 'Service is temporarily unavailable. Please try again later.';
    } else if (error.contains('data-loss')) {
      return 'Data loss occurred. Please try again.';
    } else if (error.contains('unauthenticated')) {
      return 'You need to be logged in to perform this action.';
    }
    // General Exceptions
    else if (error.contains('Google sign in cancelled')) {
      return 'Google sign in was cancelled.';
    } else if (error.contains('Facebook login cancelled')) {
      return 'Facebook login was cancelled.';
    } else if (error.contains('sign_in_failed')) {
      return 'Sign in failed. Please try again.';
    } else if (error.contains('network_error')) {
      return 'Network error. Please check your connection.';
    }
    // Unknown Error
    else {
      // Remove technical details for user-friendly message
      return _cleanErrorMessage(error);
    }
  }

  // Clean error message for user display
  static String _cleanErrorMessage(String error) {
    // Remove exception prefixes
    String cleaned = error.replaceAll('Exception: ', '');
    cleaned = cleaned.replaceAll('FirebaseAuthException: ', '');
    cleaned = cleaned.replaceAll('FirebaseException: ', '');

    // Capitalize first letter
    if (cleaned.isNotEmpty) {
      cleaned = cleaned[0].toUpperCase() + cleaned.substring(1);
    }

    return cleaned.isNotEmpty
        ? cleaned
        : 'An unexpected error occurred. Please try again.';
  }

  // Check if error is network related
  static bool isNetworkError(String error) {
    return error.contains('network-request-failed') ||
        error.contains('network_error') ||
        error.contains('SocketException') ||
        error.contains('HandshakeException');
  }

  // Check if error is authentication related
  static bool isAuthError(String error) {
    return error.contains('FirebaseAuthException') ||
        error.contains('user-not-found') ||
        error.contains('wrong-password') ||
        error.contains('invalid-email');
  }

  // Get suggestion based on error type
  static String getSuggestion(String error) {
    if (isNetworkError(error)) {
      return 'Please check your internet connection and try again.';
    } else if (error.contains('user-not-found')) {
      return 'Would you like to create a new account with this email?';
    } else if (error.contains('wrong-password')) {
      return 'Forgot your password? Use the "Forgot Password" option.';
    } else if (error.contains('email-already-in-use')) {
      return 'Try signing in instead or use a different email address.';
    } else {
      return 'Please try again in a few moments.';
    }
  }
}
