import 'package:flutter/material.dart';

/// Apple-inspired monochrome palette with whisper-thin accents.
abstract final class AppColors {
  static const Color background = Color(0xFF000000);
  static const Color surface = Color(0xFF0A0A0A);
  static const Color surfaceElevated = Color(0xFF111111);
  static const Color surfaceHover = Color(0xFF161616);

  static const Color border = Color(0x1AFFFFFF);
  static const Color borderStrong = Color(0x33FFFFFF);

  static const Color textPrimary = Color(0xFFF5F5F7);
  static const Color textSecondary = Color(0xFF86868B);
  static const Color textMuted = Color(0xFF48484A);

  static const Color accent = Color(0xFF2997FF);
  static const Color accentWarm = Color(0xFFD4C5A9);

  static const LinearGradient heroVignette = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF000000), Color(0xFF000000), Color(0xE6000000)],
    stops: [0.0, 0.55, 1.0],
  );

  static const LinearGradient subtleGlow = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0x08FFFFFF), Color(0x00000000)],
  );
}
