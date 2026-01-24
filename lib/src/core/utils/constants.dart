import 'package:flutter/material.dart';

/// Common padding values
class AppSpacing {
  static const double xxs = 2;
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double xxl = 32;
}

/// Common radius values
class AppRadius {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double circle = 50;
}

/// Common duration values
class AppDuration {
  static const Duration fast = Duration(milliseconds: 200);
  static const Duration normal = Duration(milliseconds: 300);
  static const Duration slow = Duration(milliseconds: 500);
  static const Duration verySlowl = Duration(milliseconds: 800);
}

/// Screen size helper
class ScreenSize {
  static double height(BuildContext context) =>
      MediaQuery.of(context).size.height;
  static double width(BuildContext context) =>
      MediaQuery.of(context).size.width;

  static bool isMobile(BuildContext context) => width(context) < 600;
  static bool isTablet(BuildContext context) =>
      width(context) >= 600 && width(context) < 900;
  static bool isDesktop(BuildContext context) => width(context) >= 900;

  static double devicePixelRatio(BuildContext context) =>
      MediaQuery.of(context).devicePixelRatio;

  static EdgeInsets viewInsets(BuildContext context) =>
      MediaQuery.of(context).viewInsets;

  static EdgeInsets viewPadding(BuildContext context) =>
      MediaQuery.of(context).viewPadding;
}

/// Responsive padding helper
class ResponsivePadding {
  static EdgeInsets all(BuildContext context) {
    final isPhone = ScreenSize.isMobile(context);
    return EdgeInsets.all(isPhone ? AppSpacing.md : AppSpacing.lg);
  }

  static EdgeInsets symmetric({
    required BuildContext context,
    double? horizontal,
    double? vertical,
  }) {
    return EdgeInsets.symmetric(
      horizontal: horizontal ??
          (ScreenSize.isMobile(context) ? AppSpacing.md : AppSpacing.lg),
      vertical: vertical ??
          (ScreenSize.isMobile(context) ? AppSpacing.sm : AppSpacing.md),
    );
  }
}
