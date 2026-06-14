import 'package:flutter/material.dart';
import 'package:page_adham/core/constants/app_constants.dart';
import 'package:page_adham/theme/app_colors.dart';
import 'package:page_adham/theme/app_motion.dart';

class ProfilePortrait extends StatefulWidget {
  const ProfilePortrait({
    this.size = 360,
    this.borderRadius = 28,
    this.showAmbientGlow = true,
    super.key,
  });

  final double size;
  final double borderRadius;
  final bool showAmbientGlow;

  @override
  State<ProfilePortrait> createState() => _ProfilePortraitState();
}

class _ProfilePortraitState extends State<ProfilePortrait> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: AppMotion.medium,
        curve: AppMotion.ease,
        width: widget.size,
        height: widget.size,
        transform: Matrix4.translationValues(0, _hovered ? -8.0 : 0, 0),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            if (widget.showAmbientGlow)
              Positioned(
                left: widget.size * 0.06,
                top: widget.size * 0.1,
                child: AnimatedContainer(
                  duration: AppMotion.medium,
                  width: widget.size * 0.88,
                  height: widget.size * 0.88,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(widget.borderRadius + 10),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.accentViolet.withValues(
                          alpha: _hovered ? 0.35 : 0.2,
                        ),
                        blurRadius: _hovered ? 64 : 48,
                        spreadRadius: _hovered ? 2 : 0,
                      ),
                      BoxShadow(
                        color: AppColors.accent.withValues(alpha: _hovered ? 0.25 : 0.12),
                        blurRadius: 40,
                      ),
                    ],
                  ),
                ),
              ),
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(widget.borderRadius + 2),
                gradient: AppColors.brandGradient,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.5),
                    blurRadius: 40,
                    offset: const Offset(0, 20),
                  ),
                ],
              ),
              padding: const EdgeInsets.all(2.5),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(widget.borderRadius),
                child: Image.asset(
                  AppConstants.profileImage,
                  width: widget.size,
                  height: widget.size,
                  fit: BoxFit.cover,
                  filterQuality: FilterQuality.high,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({this.size = 36, super.key});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        gradient: AppColors.brandGradient,
      ),
      padding: const EdgeInsets.all(1.5),
      child: ClipOval(
        child: Image.asset(
          AppConstants.profileImage,
          fit: BoxFit.cover,
          filterQuality: FilterQuality.medium,
        ),
      ),
    );
  }
}

class AvailabilityBadge extends StatelessWidget {
  const AvailabilityBadge({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(980),
        gradient: AppColors.surfaceGradient,
        border: Border.all(color: AppColors.borderAccent),
        boxShadow: [
          BoxShadow(
            color: AppColors.success.withValues(alpha: 0.12),
            blurRadius: 20,
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.success,
              boxShadow: [BoxShadow(color: Color(0x663DDC97), blurRadius: 8)],
            ),
          ),
          const SizedBox(width: 10),
          Text(
            AppConstants.availability,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: AppColors.textSecondary,
                ),
          ),
        ],
      ),
    );
  }
}
