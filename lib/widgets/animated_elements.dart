import 'dart:math';

import 'package:flutter/material.dart';
import 'package:page_adham/features/portfolio/domain/models/portfolio_models.dart';
import 'package:page_adham/theme/app_spacing.dart';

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
      duration: const Duration(milliseconds: 1600),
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
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Text(
          '${_animation.value.round()}${widget.suffix}',
          style: widget.style ?? Theme.of(context).textTheme.displaySmall,
        );
      },
    );
  }
}

/// Single ambient orb — GPU-friendly, no grid.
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
      duration: const Duration(seconds: 24),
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
          painter: _AmbientPainter(_controller.value),
          size: Size.infinite,
        );
      },
    );
  }
}

class _AmbientPainter extends CustomPainter {
  _AmbientPainter(this.t);

  final double t;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(
      size.width * 0.65 + sin(t * 2 * pi) * 40,
      size.height * 0.35 + cos(t * 2 * pi) * 30,
    );
    final paint = Paint()
      ..shader = const RadialGradient(
        colors: [Color(0x0AFFFFFF), Color(0x00FFFFFF)],
        stops: [0.0, 1.0],
      ).createShader(Rect.fromCircle(center: center, radius: size.width * 0.45));
    canvas.drawCircle(center, size.width * 0.45, paint);
  }

  @override
  bool shouldRepaint(covariant _AmbientPainter old) => old.t != t;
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (var i = 0; i < stats.length; i++) ...[
                _StatCell(stat: stats[i]),
                if (i < stats.length - 1) const SizedBox(height: AppSpacing.lg),
              ],
            ],
          );
        }

        return Row(
          children: [
            for (var i = 0; i < stats.length; i++) ...[
              Expanded(child: _StatCell(stat: stats[i])),
              if (i < stats.length - 1) const SizedBox(width: AppSpacing.lg),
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AnimatedCounter(value: stat.value, suffix: stat.suffix),
        const SizedBox(height: 6),
        Text(stat.label, style: Theme.of(context).textTheme.bodyMedium),
      ],
    );
  }
}
