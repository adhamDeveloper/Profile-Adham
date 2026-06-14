import 'package:flutter/material.dart';
import 'package:page_adham/theme/app_colors.dart';
import 'package:page_adham/theme/app_motion.dart';

/// Lightweight surface — no expensive backdrop blur.
class LuxurySurface extends StatefulWidget {
  const LuxurySurface({
    required this.child,
    this.padding,
    this.borderRadius = 20,
    this.onTap,
    this.interactive = false,
    super.key,
  });

  final Widget child;
  final EdgeInsetsGeometry? padding;
  final double borderRadius;
  final VoidCallback? onTap;
  final bool interactive;

  @override
  State<LuxurySurface> createState() => _LuxurySurfaceState();
}

class _LuxurySurfaceState extends State<LuxurySurface> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final content = AnimatedContainer(
      duration: AppMotion.fast,
      curve: AppMotion.ease,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(widget.borderRadius),
        color: _hovered && widget.interactive
            ? AppColors.surfaceHover
            : AppColors.surface,
        border: Border.all(
          color: _hovered ? AppColors.borderStrong : AppColors.border,
        ),
      ),
      padding: widget.padding ?? const EdgeInsets.all(28),
      child: widget.child,
    );

    return MouseRegion(
      onEnter: widget.interactive ? (_) => setState(() => _hovered = true) : null,
      onExit: widget.interactive ? (_) => setState(() => _hovered = false) : null,
      child: widget.onTap != null
          ? GestureDetector(onTap: widget.onTap, child: content)
          : content,
    );
  }
}

/// Backward-compatible alias.
typedef GlassContainer = LuxurySurface;
