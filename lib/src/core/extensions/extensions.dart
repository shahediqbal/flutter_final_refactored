extension StringExtension on String {
  /// Check if string is a valid email
  bool isValidEmail() {
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    return emailRegex.hasMatch(this);
  }

  /// Check if string is a valid phone number
  bool isValidPhoneNumber() {
    final phoneRegex = RegExp(r'^\+?[0-9]{10,15}$');
    return phoneRegex.hasMatch(this);
  }

  /// Check if string is a strong password
  bool isStrongPassword() {
    final passwordRegex = RegExp(
      r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$',
    );
    return passwordRegex.hasMatch(this);
  }

  /// Capitalize first letter
  String capitalize() {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1)}';
  }

  /// Convert to title case
  String toTitleCase() {
    return split(' ').map((word) => word.capitalize()).join(' ');
  }

  /// Check if string is numeric
  bool isNumeric() {
    final numericRegex = RegExp(r'^-?\d+$');
    return numericRegex.hasMatch(this);
  }

  /// Remove all whitespace
  String removeWhitespace() {
    return replaceAll(RegExp(r'\s+'), '');
  }
}

extension ListExtension<T> on List<T> {
  /// Check if list is empty
  bool get isEmpty => length == 0;

  /// Check if list is not empty
  bool get isNotEmpty => length > 0;

  /// Get first element or null
  T? getFirstOrNull() {
    if (isEmpty) return null;
    return first;
  }

  /// Get last element or null
  T? getLastOrNull() {
    if (isEmpty) return null;
    return last;
  }
}

extension MapExtension<K, V> on Map<K, V> {
  /// Check if map is empty
  bool get isEmpty => length == 0;

  /// Check if map is not empty
  bool get isNotEmpty => length > 0;
}

extension IntExtension on int {
  /// Convert seconds to milliseconds
  int get ms => this * 1000;

  /// Check if number is positive
  bool get isPositive => this > 0;

  /// Check if number is negative
  bool get isNegative => this < 0;

  /// Check if number is zero
  bool get isZero => this == 0;
}

extension DurationExtension on Duration {
  /// Convert duration to readable string
  String toReadableString() {
    final hours = inHours;
    final minutes = inMinutes.remainder(60);
    final seconds = inSeconds.remainder(60);

    if (hours > 0) {
      return '$hours h $minutes m $seconds s';
    } else if (minutes > 0) {
      return '$minutes m $seconds s';
    } else {
      return '$seconds s';
    }
  }
}
