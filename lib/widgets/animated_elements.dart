import 'dart:math';

import 'package:flutter/material.dart';
import 'package:page_adham/features/portfolio/domain/models/portfolio_models.dart';
import 'package:page_adham/theme/app_colors.dart';
import 'package:page_adham/theme/app_spacing.dart';
import 'package:page_adham/widgets/gradient_text.dart';
import 'package:page_adham/widgets/luxury_surface.dart';

class AnimatedCounter extends StatefulWidget {
  const AnimatedCounter({
    required this.value,
    required this.suffix,
    this.style,
    super.key,
  });

  final int value;
  final String suffix;
  final TextStyle? style;

  @override
  State<AnimatedCounter> createState() => _AnimatedCounterState();
}

class _AnimatedCounterState extends State<AnimatedCounter>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    );
    _animation = Tween<double>(begin: 0, end: widget.value.toDouble()).animate(
      CurvedAnimation(parent: _controller, curve: const Cubic(0.16, 1, 0.3, 1)),
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final baseStyle = widget.style ?? Theme.of(context).textTheme.displaySmall!;
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return GradientText(
          '${_animation.value.round()}${widget.suffix}',
          style: baseStyle,
          gradient: AppColors.brandGradientHorizontal,
        );
      },
    );
  }
}

class AmbientBackground extends StatefulWidget {
  const AmbientBackground({super.key});

  @override
  State<AmbientBackground> createState() => _AmbientBackgroundState();
}

class _AmbientBackgroundState extends State<AmbientBackground>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 28),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return CustomPaint(
          painter: _AuroraPainter(_controller.value),
          size: Size.infinite,
        );
      },
    );
  }
}

class _AuroraPainter extends CustomPainter {
  _AuroraPainter(this.t);

  final double t;

  @override
  void paint(Canvas canvas, Size size) {
    final orbs = [
      _Orb(0.72, 0.28, 0.42, AppColors.accent, 0.14),
      _Orb(0.18, 0.62, 0.35, AppColors.accentViolet, 0.10),
      _Orb(0.55, 0.78, 0.28, AppColors.accentCyan, 0.08),
    ];

    for (final orb in orbs) {
      final cx = orb.x * size.width + sin(t * 2 * pi + orb.x * 3) * 36;
      final cy = orb.y * size.height + cos(t * 2 * pi + orb.y * 2) * 28;
      final radius = orb.radius * size.width;
      final paint = Paint()
        ..shader = RadialGradient(
          colors: [orb.color.withValues(alpha: orb.alpha), Colors.transparent],
        ).createShader(Rect.fromCircle(center: Offset(cx, cy), radius: radius));
      canvas.drawCircle(Offset(cx, cy), radius, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _AuroraPainter old) => old.t != t;
}

class _Orb {
  const _Orb(this.x, this.y, this.radius, this.color, this.alpha);
  final double x;
  final double y;
  final double radius;
  final Color color;
  final double alpha;
}

class StatRow extends StatelessWidget {
  const StatRow({required this.stats, super.key});

  final List<StatModel> stats;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 640) {
          return Column(
            children: [
              for (var i = 0; i < stats.length; i++) ...[
                _StatCell(stat: stats[i]),
                if (i < stats.length - 1) const SizedBox(height: AppSpacing.md),
              ],
            ],
          );
        }

        return Row(
          children: [
            for (var i = 0; i < stats.length; i++) ...[
              Expanded(child: _StatCell(stat: stats[i])),
              if (i < stats.length - 1) const SizedBox(width: AppSpacing.md),
            ],
          ],
        );
      },
    );
  }
}

class _StatCell extends StatelessWidget {
  const _StatCell({required this.stat});

  final StatModel stat;

  @override
  Widget build(BuildContext context) {
    return LuxurySurface(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AnimatedCounter(value: stat.value, suffix: stat.suffix),
          const SizedBox(height: 8),
          Text(stat.label, style: Theme.of(context).textTheme.bodyMedium),
        ],
      ),
    );
  }
}

class TechPill extends StatefulWidget {
  const TechPill({required this.label, super.key});

  final String label;

  @override
  State<TechPill> createState() => _TechPillState();
}

class _TechPillState extends State<TechPill> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          gradient: _hovered ? AppColors.surfaceGradient : null,
          color: _hovered ? null : AppColors.surface,
          border: Border.all(
            color: _hovered ? AppColors.borderAccent : AppColors.border,
          ),
          boxShadow: _hovered
              ? [
                  BoxShadow(
                    color: AppColors.accent.withValues(alpha: 0.15),
                    blurRadius: 16,
                  ),
                ]
              : null,
        ),
        child: Text(
          widget.label,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: _hovered ? AppColors.textPrimary : AppColors.textSecondary,
              ),
        ),
      ),
    );
  }
}
