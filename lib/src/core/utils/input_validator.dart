/// Input validation utilities
class InputValidator {
  /// Validate email
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }
    const pattern = r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';
    final regex = RegExp(pattern);
    if (!regex.hasMatch(value)) {
      return 'Enter a valid email address';
    }
    return null;
  }

  /// Validate password
  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }
    if (value.length < 6) {
      return 'Password must be at least 6 characters';
    }
    return null;
  }

  /// Validate phone number
  static String? validatePhoneNumber(String? value) {
    if (value == null || value.isEmpty) {
      return 'Phone number is required';
    }
    const pattern = r'^\d{10,15}$';
    final regex = RegExp(pattern);
    if (!regex.hasMatch(value)) {
      return 'Enter a valid phone number';
    }
    return null;
  }

  /// Validate OTP
  static String? validateOTP(String? value) {
    if (value == null || value.isEmpty) {
      return 'OTP is required';
    }
    if (value.length != 6) {
      return 'OTP must be 6 digits';
    }
    if (!_isNumeric(value)) {
      return 'OTP must contain only digits';
    }
    return null;
  }

  /// Validate username
  static String? validateUsername(String? value) {
    if (value == null || value.isEmpty) {
      return 'Username is required';
    }
    if (value.length < 3) {
      return 'Username must be at least 3 characters';
    }
    if (value.length > 20) {
      return 'Username must not exceed 20 characters';
    }
    const pattern = r'^[a-zA-Z0-9_]+$';
    final regex = RegExp(pattern);
    if (!regex.hasMatch(value)) {
      return 'Username can only contain letters, numbers, and underscores';
    }
    return null;
  }

  /// Validate required field
  static String? validateRequired(String? value) {
    if (value == null || value.isEmpty) {
      return 'This field is required';
    }
    return null;
  }

  /// Validate minimum length
  static String? Function(String?) minLength(int length) {
    return (String? value) {
      if (value == null || value.isEmpty) {
        return 'This field is required';
      }
      if (value.length < length) {
        return 'Minimum length is $length characters';
      }
      return null;
    };
  }

  /// Validate maximum length
  static String? Function(String?) maxLength(int length) {
    return (String? value) {
      if (value == null) {
        return null;
      }
      if (value.length > length) {
        return 'Maximum length is $length characters';
      }
      return null;
    };
  }

  static bool _isNumeric(String value) {
    final numericRegex = RegExp(r'^-?\d+$');
    return numericRegex.hasMatch(value);
  }
}

extension ValidatorExtension on String {
  bool get isNumeric {
    final numericRegex = RegExp(r'^-?\d+$');
    return numericRegex.hasMatch(this);
  }
}
