import 'package:flutter/material.dart';
import 'package:page_adham/core/utils/responsive.dart';

/// Consistent spatial rhythm — generous Apple-style whitespace.
abstract final class AppSpacing {
  static const double xs = 8;
  static const double sm = 16;
  static const double md = 24;
  static const double lg = 40;
  static const double xl = 64;
  static const double xxl = 96;
  static const double section = 140;

  static const double contentMaxWidth = 980;
  static const double proseMaxWidth = 640;

  static double sectionVertical(BuildContext context) {
    return switch (Responsive.of(context)) {
      ScreenSize.mobile => 96,
      ScreenSize.tablet => 120,
      ScreenSize.desktop => section,
    };
  }

  static EdgeInsets sectionPadding(BuildContext context) {
    return EdgeInsets.symmetric(
      horizontal: Responsive.horizontalPadding(context),
      vertical: sectionVertical(context),
    );
  }
}
