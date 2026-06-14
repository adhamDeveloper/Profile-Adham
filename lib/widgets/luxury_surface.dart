import 'package:flutter/material.dart';
import 'package:page_adham/theme/app_colors.dart';
import 'package:page_adham/theme/app_motion.dart';

class LuxurySurface extends StatefulWidget {
  const LuxurySurface({
    required this.child,
    this.padding,
    this.borderRadius = 20,
    this.onTap,
    this.interactive = false,
    this.accentBorder = false,
    super.key,
  });

  final Widget child;
  final EdgeInsetsGeometry? padding;
  final double borderRadius;
  final VoidCallback? onTap;
  final bool interactive;
  final bool accentBorder;

  @override
  State<LuxurySurface> createState() => _LuxurySurfaceState();
}

class _LuxurySurfaceState extends State<LuxurySurface> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final showAccent = widget.accentBorder || (_hovered && widget.interactive);

    final content = AnimatedContainer(
      duration: AppMotion.fast,
      curve: AppMotion.ease,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(widget.borderRadius),
        gradient: AppColors.surfaceGradient,
        border: Border.all(
          color: showAccent ? AppColors.borderAccent : AppColors.border,
        ),
        boxShadow: _hovered && widget.interactive
            ? [
                BoxShadow(
                  color: AppColors.accent.withValues(alpha: 0.12),
                  blurRadius: 32,
                  offset: const Offset(0, 12),
                ),
              ]
            : [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.25),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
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

typedef GlassContainer = LuxurySurface;
