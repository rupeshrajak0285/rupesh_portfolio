import 'package:flutter/material.dart';

enum DeviceType { mobile, tablet, desktop }

class Responsive {
  Responsive._();

  static const double mobileBreakpoint = 700;
  static const double tabletBreakpoint = 1100;

  /// Large monitors: more columns and larger type from here on.
  static const double wideBreakpoint = 1680;

  /// Sections use the full window; this only stops lines on ultra-wide screens.
  static const double maxContentWidth = 3200;

  static DeviceType of(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    if (width < mobileBreakpoint) return DeviceType.mobile;
    if (width < tabletBreakpoint) return DeviceType.tablet;
    return DeviceType.desktop;
  }

  static bool isMobile(BuildContext context) => of(context) == DeviceType.mobile;
  static bool isTablet(BuildContext context) => of(context) == DeviceType.tablet;
  static bool isDesktop(BuildContext context) => of(context) == DeviceType.desktop;
  static bool isWide(BuildContext context) => MediaQuery.sizeOf(context).width >= wideBreakpoint;

  static double horizontalPadding(BuildContext context) {
    switch (of(context)) {
      case DeviceType.mobile:
        return 20;
      case DeviceType.tablet:
        return 40;
      case DeviceType.desktop:
        return (MediaQuery.sizeOf(context).width * .042).clamp(48.0, 120.0);
    }
  }

  /// Picks a value depending on the current device type.
  static T value<T>(
    BuildContext context, {
    required T mobile,
    T? tablet,
    required T desktop,
    T? wide,
  }) {
    switch (of(context)) {
      case DeviceType.mobile:
        return mobile;
      case DeviceType.tablet:
        return tablet ?? desktop;
      case DeviceType.desktop:
        return isWide(context) ? wide ?? desktop : desktop;
    }
  }

  /// 1.0 up to a laptop, rising to 1.25 on a 2560 px monitor, so text keeps
  /// its proportion to the window instead of looking lost on it.
  static double textFactor(double width) => 1 + ((width - 1500) / 1060).clamp(0.0, 1.0) * .25;

  /// `MaterialApp.builder` that applies [textFactor] on top of the user's setting.
  static Widget textScaleBuilder(BuildContext context, Widget? child) {
    final media = MediaQuery.of(context);
    return MediaQuery(
      data: media.copyWith(textScaler: TextScaler.linear(media.textScaler.scale(1) * textFactor(media.size.width))),
      child: child ?? const SizedBox.shrink(),
    );
  }
}
