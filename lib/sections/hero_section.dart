import 'package:flutter/material.dart';
import 'package:page_adham/core/constants/app_constants.dart';
import 'package:page_adham/core/services/analytics_service.dart';
import 'package:page_adham/core/utils/responsive.dart';
import 'package:page_adham/core/utils/scroll_utils.dart';
import 'package:page_adham/theme/app_colors.dart';
import 'package:page_adham/theme/app_motion.dart';
import 'package:page_adham/theme/app_spacing.dart';
import 'package:page_adham/widgets/animated_elements.dart';
import 'package:page_adham/widgets/premium_button.dart';
import 'package:page_adham/widgets/reveal_on_scroll.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({required this.sectionKey, super.key});

  final GlobalKey sectionKey;

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    final nameStyle = Theme.of(context).textTheme.displayLarge?.copyWith(
          fontSize: isMobile ? 52 : 80,
          letterSpacing: isMobile ? -1.6 : -2.8,
        );

    return SizedBox(
      key: sectionKey,
      height: MediaQuery.sizeOf(context).height,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          const ColoredBox(color: AppColors.background),
          const AmbientBackground(),
          const DecoratedBox(decoration: BoxDecoration(gradient: AppColors.heroVignette)),
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: Responsive.horizontalPadding(context)),
              child: Align(
                alignment: isMobile ? Alignment.center : Alignment.centerLeft,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: AppSpacing.contentMaxWidth),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment:
                        isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
                    children: [
                      RevealOnScroll(
                        child: Text(
                          AppConstants.title.toUpperCase(),
                          style: Theme.of(context).textTheme.labelLarge,
                          textAlign: isMobile ? TextAlign.center : TextAlign.start,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      RevealOnScroll(
                        delay: const Duration(milliseconds: 80),
                        child: Text(
                          AppConstants.name,
                          style: nameStyle,
                          textAlign: isMobile ? TextAlign.center : TextAlign.start,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      RevealOnScroll(
                        delay: const Duration(milliseconds: 160),
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: AppSpacing.proseMaxWidth),
                          child: Text(
                            AppConstants.tagline,
                            textAlign: isMobile ? TextAlign.center : TextAlign.start,
                            style: Theme.of(context).textTheme.bodyLarge,
                          ),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xl),
                      RevealOnScroll(
                        delay: const Duration(milliseconds: 240),
                        child: Wrap(
                          spacing: 14,
                          runSpacing: 14,
                          alignment:
                              isMobile ? WrapAlignment.center : WrapAlignment.start,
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
                    ],
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 36,
            left: 0,
            right: 0,
            child: Center(
              child: _ScrollHint(),
            ),
          ),
        ],
      ),
    );
  }
}

class _ScrollHint extends StatefulWidget {
  @override
  State<_ScrollHint> createState() => _ScrollHintState();
}

class _ScrollHintState extends State<_ScrollHint> with SingleTickerProviderStateMixin {
  late AnimationController _c;

  @override
  void initState() {
    super.initState();
    _c = AnimationController(vsync: this, duration: const Duration(seconds: 2))..repeat(reverse: true);
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: Tween<double>(begin: 0.35, end: 0.8).animate(
        CurvedAnimation(parent: _c, curve: AppMotion.ease),
      ),
      child: const Icon(Icons.arrow_downward, size: 16, color: AppColors.textMuted),
    );
  }
}
