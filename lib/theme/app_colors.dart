import 'package:flutter/material.dart';

/// Obsidian Aurora — deep space dark with electric blue-violet accents.
abstract final class AppColors {
  static const Color background = Color(0xFF03040A);
  static const Color backgroundElevated = Color(0xFF060812);
  static const Color surface = Color(0xFF0C0F18);
  static const Color surfaceElevated = Color(0xFF131825);
  static const Color surfaceHover = Color(0xFF1A2030);

  static const Color border = Color(0x14FFFFFF);
  static const Color borderStrong = Color(0x28FFFFFF);
  static const Color borderAccent = Color(0x405B8CFF);

  static const Color textPrimary = Color(0xFFF3F1EC);
  static const Color textSecondary = Color(0xFF9BA3B5);
  static const Color textMuted = Color(0xFF5C6478);

  static const Color accent = Color(0xFF5B8CFF);
  static const Color accentViolet = Color(0xFF8B5CF6);
  static const Color accentCyan = Color(0xFF38BDF8);
  static const Color accentWarm = Color(0xFFE8B86D);
  static const Color success = Color(0xFF3DDC97);

  static const LinearGradient brandGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [accent, accentViolet],
  );

  static const LinearGradient brandGradientHorizontal = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [accent, accentViolet, accentCyan],
  );

  static const LinearGradient warmAccent = LinearGradient(
    colors: [accentWarm, Color(0xFFD4956A)],
  );

  static const LinearGradient heroVignette = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0x0003040A),
      Color(0xCC03040A),
      Color(0xFF03040A),
    ],
    stops: [0.0, 0.65, 1.0],
  );

  static const LinearGradient surfaceGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF141B2B), Color(0xFF0C0F18)],
  );

  static const LinearGradient progressGradient = LinearGradient(
    colors: [accent, accentViolet],
  );

  static LinearGradient sectionWash(int index) {
    final washes = [
      const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0x0A5B8CFF), Color(0x0003040A)],
      ),
      const LinearGradient(
        begin: Alignment.topRight,
        end: Alignment.bottomLeft,
        colors: [Color(0x088B5CF6), Color(0x0003040A)],
      ),
      const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Color(0x0638BDF8), Color(0x0003040A)],
      ),
    ];
    return washes[index % washes.length];
  }
}
