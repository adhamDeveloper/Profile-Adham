import 'package:flutter/material.dart';
import 'package:page_adham/theme/app_colors.dart';
import 'package:page_adham/theme/app_motion.dart';

enum PremiumButtonVariant { primary, secondary, ghost }

class PremiumButton extends StatefulWidget {
  const PremiumButton({
    required this.label,
    required this.onPressed,
    this.variant = PremiumButtonVariant.primary,
    this.semanticLabel,
    super.key,
  });

  final String label;
  final VoidCallback onPressed;
  final PremiumButtonVariant variant;
  final String? semanticLabel;

  @override
  State<PremiumButton> createState() => _PremiumButtonState();
}

class _PremiumButtonState extends State<PremiumButton> {
  bool _hovered = false;
  bool _pressed = false;
  Offset _offset = Offset.zero;

  void _onHover(PointerEvent event, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final delta = (event.localPosition - center) / 14;
    setState(() => _offset = Offset(delta.dx.clamp(-3.0, 3.0), delta.dy.clamp(-2.0, 2.0)));
  }

  @override
  Widget build(BuildContext context) {
    final isPrimary = widget.variant == PremiumButtonVariant.primary;
    final isGhost = widget.variant == PremiumButtonVariant.ghost;

    return Semantics(
      button: true,
      label: widget.semanticLabel ?? widget.label,
      child: LayoutBuilder(
        builder: (context, constraints) {
          return MouseRegion(
            onEnter: (_) => setState(() => _hovered = true),
            onExit: (_) => setState(() {
              _hovered = false;
              _offset = Offset.zero;
            }),
            onHover: (e) => _onHover(e, Size(constraints.maxWidth, 46)),
            child: GestureDetector(
              onTapDown: (_) => setState(() => _pressed = true),
              onTapUp: (_) => setState(() => _pressed = false),
              onTapCancel: () => setState(() => _pressed = false),
              onTap: widget.onPressed,
              child: AnimatedContainer(
                duration: AppMotion.fast,
                curve: AppMotion.ease,
                transform: Matrix4.translationValues(
                  _offset.dx,
                  _offset.dy + (_pressed ? 1 : 0),
                  0,
                ),
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(980),
                  gradient: isPrimary ? AppColors.brandGradient : null,
                  color: isPrimary
                      ? null
                      : _hovered
                          ? AppColors.surfaceHover
                          : Colors.transparent,
                  border: isPrimary
                      ? null
                      : Border.all(
                          color: _hovered ? AppColors.borderAccent : AppColors.border,
                        ),
                  boxShadow: isPrimary && _hovered
                      ? [
                          BoxShadow(
                            color: AppColors.accent.withValues(alpha: 0.45),
                            blurRadius: 24,
                            offset: const Offset(0, 6),
                          ),
                        ]
                      : null,
                ),
                child: AnimatedDefaultTextStyle(
                  duration: AppMotion.fast,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    letterSpacing: -0.1,
                    color: isPrimary
                        ? Colors.white
                        : _hovered
                            ? AppColors.textPrimary
                            : isGhost
                                ? AppColors.textSecondary
                                : AppColors.textSecondary,
                  ),
                  child: Text(widget.label),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
