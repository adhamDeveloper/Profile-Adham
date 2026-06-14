import 'package:flutter/material.dart';
import 'package:page_adham/core/constants/app_constants.dart';
import 'package:page_adham/core/services/analytics_service.dart';
import 'package:page_adham/core/utils/responsive.dart';
import 'package:page_adham/core/utils/scroll_utils.dart';
import 'package:page_adham/theme/app_colors.dart';
import 'package:page_adham/theme/app_motion.dart';
import 'package:page_adham/theme/app_spacing.dart';
import 'package:page_adham/widgets/animated_elements.dart';
import 'package:page_adham/widgets/gradient_text.dart';
import 'package:page_adham/widgets/premium_button.dart';
import 'package:page_adham/widgets/profile_portrait.dart';
import 'package:page_adham/widgets/reveal_on_scroll.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({required this.sectionKey, super.key});

  final GlobalKey sectionKey;

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    final isTablet = Responsive.isTablet(context);
    final size = MediaQuery.sizeOf(context);

    return SizedBox(
      key: sectionKey,
      height: size.height,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          const ColoredBox(color: AppColors.background),
          const AmbientBackground(),
          const DecoratedBox(decoration: BoxDecoration(gradient: AppColors.heroVignette)),
          // Fine grid overlay
          CustomPaint(painter: _GridPainter()),
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: Responsive.horizontalPadding(context)),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1100),
                  child: isMobile
                      ? const _MobileHero()
                      : _DesktopHero(compact: isTablet),
                ),
              ),
            ),
          ),
          const Positioned(
            bottom: 36,
            left: 0,
            right: 0,
            child: Center(child: _ScrollHint()),
          ),
        ],
      ),
    );
  }
}

class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.border.withValues(alpha: 0.35)
      ..strokeWidth = 0.5;
    const step = 80.0;
    for (var x = 0.0; x < size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (var y = 0.0; y < size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _DesktopHero extends StatelessWidget {
  const _DesktopHero({required this.compact});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    final photoSize = compact ? 300.0 : 400.0;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          flex: compact ? 52 : 55,
          child: const _HeroCopy(align: CrossAxisAlignment.start),
        ),
        SizedBox(width: compact ? 32 : 56),
        Expanded(
          flex: compact ? 48 : 45,
          child: Align(
            alignment: Alignment.centerRight,
            child: RevealOnScroll(
              delay: const Duration(milliseconds: 180),
              child: ProfilePortrait(size: photoSize),
            ),
          ),
        ),
      ],
    );
  }
}

class _MobileHero extends StatelessWidget {
  const _MobileHero();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        RevealOnScroll(
          child: ProfilePortrait(
            size: Responsive.isMobile(context) ? 220 : 260,
            borderRadius: 24,
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        const _HeroCopy(align: CrossAxisAlignment.center),
      ],
    );
  }
}

class _HeroCopy extends StatelessWidget {
  const _HeroCopy({required this.align});

  final CrossAxisAlignment align;

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    final textAlign = isMobile ? TextAlign.center : TextAlign.start;
    final nameStyle = Theme.of(context).textTheme.displayLarge!.copyWith(
          fontSize: isMobile ? 46 : 80,
          letterSpacing: isMobile ? -1.5 : -3.0,
          height: 0.95,
        );

    return Column(
      crossAxisAlignment: align,
      children: [
        RevealOnScroll(child: const AvailabilityBadge()),
        const SizedBox(height: AppSpacing.lg),
        RevealOnScroll(
          delay: const Duration(milliseconds: 60),
          child: Text(
            AppConstants.title,
            textAlign: textAlign,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: AppColors.accentCyan,
                  fontWeight: FontWeight.w500,
                ),
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        RevealOnScroll(
          delay: const Duration(milliseconds: 100),
          child: GradientText(
            AppConstants.name,
            style: nameStyle,
            gradient: AppColors.brandGradientHorizontal,
            textAlign: textAlign,
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        RevealOnScroll(
          delay: const Duration(milliseconds: 160),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: AppSpacing.proseMaxWidth),
            child: Text(
              AppConstants.tagline,
              textAlign: textAlign,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        RevealOnScroll(
          delay: const Duration(milliseconds: 220),
          child: Wrap(
            spacing: 14,
            runSpacing: 14,
            alignment: isMobile ? WrapAlignment.center : WrapAlignment.start,
            children: [
              PremiumButton(
                label: 'View work',
                onPressed: () {
                  AnalyticsService.instance.logCtaClick('view_work');
                  navigateToSection(SectionIds.projects);
                },
              ),
              PremiumButton(
                label: 'Get in touch',
                variant: PremiumButtonVariant.secondary,
                onPressed: () {
                  AnalyticsService.instance.logCtaClick('contact');
                  navigateToSection(SectionIds.contact);
                },
              ),
            ],
          ),
        ),
        if (!isMobile) ...[
          const SizedBox(height: AppSpacing.lg),
          RevealOnScroll(
            delay: const Duration(milliseconds: 280),
            child: _HeroMetrics(),
          ),
        ],
      ],
    );
  }
}

class _HeroMetrics extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final items = [
      '${AppConstants.yearsExperience}+ yrs',
      '45+ projects',
      'Flutter expert',
    ];
    return Row(
      children: [
        for (var i = 0; i < items.length; i++) ...[
          Text(
            items[i],
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: AppColors.textMuted,
                ),
          ),
          if (i < items.length - 1) ...[
            const SizedBox(width: 16),
            Container(
              width: 4,
              height: 4,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: AppColors.brandGradient,
              ),
            ),
            const SizedBox(width: 16),
          ],
        ],
      ],
    );
  }
}

class _ScrollHint extends StatefulWidget {
  const _ScrollHint();

  @override
  State<_ScrollHint> createState() => _ScrollHintState();
}

class _ScrollHintState extends State<_ScrollHint> with SingleTickerProviderStateMixin {
  late AnimationController _c;

  @override
  void initState() {
    super.initState();
    _c = AnimationController(vsync: this, duration: const Duration(seconds: 2))
      ..repeat(reverse: true);
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: Tween<double>(begin: 0.3, end: 0.9).animate(
        CurvedAnimation(parent: _c, curve: AppMotion.ease),
      ),
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.border),
          gradient: AppColors.surfaceGradient,
        ),
        child: const Icon(Icons.arrow_downward, size: 16, color: AppColors.textMuted),
      ),
    );
  }
}
