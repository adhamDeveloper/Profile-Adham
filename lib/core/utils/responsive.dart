import 'package:flutter/material.dart';

enum ScreenSize { mobile, tablet, desktop }

abstract final class Responsive {
  static const double mobileBreakpoint = 734;
  static const double tabletBreakpoint = 1068;
  static const double desktopMaxWidth = 980;

  static ScreenSize of(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    if (width < mobileBreakpoint) return ScreenSize.mobile;
    if (width < tabletBreakpoint) return ScreenSize.tablet;
    return ScreenSize.desktop;
  }

  static bool isMobile(BuildContext context) =>
      of(context) == ScreenSize.mobile;

  static bool isTablet(BuildContext context) =>
      of(context) == ScreenSize.tablet;

  static bool isDesktop(BuildContext context) =>
      of(context) == ScreenSize.desktop;

  static double horizontalPadding(BuildContext context) {
    return switch (of(context)) {
      ScreenSize.mobile => 24,
      ScreenSize.tablet => 48,
      ScreenSize.desktop => 80,
    };
  }

  static int gridColumns(BuildContext context, {int mobile = 1, int tablet = 2, int desktop = 2}) {
    return switch (of(context)) {
      ScreenSize.mobile => mobile,
      ScreenSize.tablet => tablet,
      ScreenSize.desktop => desktop,
    };
  }
}
