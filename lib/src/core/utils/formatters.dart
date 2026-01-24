import 'package:intl/intl.dart';

/// Date and time formatting utilities
class DateTimeFormatter {
  /// Format datetime to 'MMM dd, yyyy'
  static String toDateString(DateTime dateTime) {
    return DateFormat('MMM dd, yyyy').format(dateTime);
  }

  /// Format datetime to 'HH:mm'
  static String toTimeString(DateTime dateTime) {
    return DateFormat('HH:mm').format(dateTime);
  }

  /// Format datetime to 'MMM dd, yyyy HH:mm'
  static String toDateTimeString(DateTime dateTime) {
    return DateFormat('MMM dd, yyyy HH:mm').format(dateTime);
  }

  /// Format datetime to 'dd/MM/yyyy'
  static String toShortDateString(DateTime dateTime) {
    return DateFormat('dd/MM/yyyy').format(dateTime);
  }

  /// Get relative time string (e.g., '2 hours ago')
  static String getRelativeTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inSeconds < 60) {
      return 'just now';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes} minutes ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours} hours ago';
    } else if (difference.inDays < 7) {
      return '${difference.inDays} days ago';
    } else {
      return toDateString(dateTime);
    }
  }

  /// Check if date is today
  static bool isToday(DateTime dateTime) {
    final now = DateTime.now();
    return dateTime.year == now.year &&
        dateTime.month == now.month &&
        dateTime.day == now.day;
  }

  /// Check if date is yesterday
  static bool isYesterday(DateTime dateTime) {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    return dateTime.year == yesterday.year &&
        dateTime.month == yesterday.month &&
        dateTime.day == yesterday.day;
  }

  /// Get formatted date with fallback
  static String formatWithFallback(DateTime? dateTime) {
    return dateTime != null ? toDateTimeString(dateTime) : 'N/A';
  }
}

/// Number formatting utilities
class NumberFormatter {
  /// Format number with thousand separators
  static String formatNumber(num number) {
    final formatter = NumberFormat('#,###.##');
    return formatter.format(number);
  }

  /// Format currency
  static String formatCurrency(double amount, {String symbol = '\$'}) {
    return '$symbol${formatNumber(amount)}';
  }

  /// Format percentage
  static String formatPercentage(double percentage) {
    return '${percentage.toStringAsFixed(2)}%';
  }

  /// Format file size
  static String formatFileSize(int bytes) {
    if (bytes <= 0) return '0 B';
    const suffixes = ['B', 'KB', 'MB', 'GB', 'TB'];
    int i = (bytes.toString().length ~/ 3).toInt();
    double value = (bytes / (1000 ^ i));
    return '${value.toStringAsFixed(2)} ${suffixes[i]}';
  }

  /// Format phone number
  static String formatPhoneNumber(String phoneNumber) {
    final clean = phoneNumber.replaceAll(RegExp(r'\D'), '');
    if (clean.length == 10) {
      return '(${clean.substring(0, 3)}) ${clean.substring(3, 6)}-${clean.substring(6)}';
    }
    return phoneNumber;
  }
}
