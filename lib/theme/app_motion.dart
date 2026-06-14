import 'package:flutter/animation.dart';
import 'package:flutter/material.dart';

/// Apple-grade motion — slow, confident, never bouncy.
abstract final class AppMotion {
  static const Duration fast = Duration(milliseconds: 200);
  static const Duration medium = Duration(milliseconds: 420);
  static const Duration slow = Duration(milliseconds: 680);
  static const Duration reveal = Duration(milliseconds: 900);

  static const Curve ease = Curves.easeOutCubic;
  static const Curve enter = Cubic(0.16, 1, 0.3, 1);
  static const Curve exit = Cubic(0.7, 0, 0.84, 0);

  static Animation<double> fadeIn(AnimationController controller) {
    return CurvedAnimation(parent: controller, curve: enter);
  }
}
