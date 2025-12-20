// Possible email-related error types
enum EmailErrorType {
  none,
  fileNotFound,
  invalidFormat,
  bodyVerificationFailed,
  imageVerificationFailed,
  unknown,
}

// Centralized helper for mapping errors to user-friendly messages
class EmailErrorHandler {
  // Returns a user-facing error message based on the error type
  static String messageFor(EmailErrorType type) {
    switch (type) {
      case EmailErrorType.fileNotFound:
        return 'Email file could not be found';
      case EmailErrorType.invalidFormat:
        return 'Email file is corrupted or invalid';
      case EmailErrorType.bodyVerificationFailed:
        return 'Email body integrity check failed';
      case EmailErrorType.imageVerificationFailed:
        return 'Email image integrity check failed';
      case EmailErrorType.unknown:
        return 'An unexpected error occurred';
      case EmailErrorType.none:
        return '';
    }
  }
}
