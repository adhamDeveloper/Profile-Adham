import 'package:flutter/material.dart';
import 'package:page_adham/core/constants/app_constants.dart';
import 'package:page_adham/core/utils/responsive.dart';
import 'package:page_adham/features/portfolio/data/repositories/portfolio_repository.dart';
import 'package:page_adham/theme/app_colors.dart';
import 'package:page_adham/theme/app_spacing.dart';
import 'package:page_adham/widgets/animated_elements.dart';
import 'package:page_adham/widgets/contact_form.dart';
import 'package:page_adham/widgets/profile_portrait.dart';
import 'package:page_adham/widgets/reveal_on_scroll.dart';
import 'package:page_adham/widgets/section_header.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({required this.sectionKey, super.key});

  final GlobalKey sectionKey;
  static const _repo = PortfolioRepository();

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    return SectionContainer(
      sectionKey: sectionKey,
      child: Padding(
        padding: AppSpacing.sectionPadding(context),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: AppSpacing.contentMaxWidth),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (isMobile) ...[
                  const SectionHeader(
                    eyebrow: 'About',
                    title: 'Engineering with\nintention.',
                    subtitle: AppConstants.aboutIntro,
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  Center(
                    child: RevealOnScroll(
                      child: ProfilePortrait(size: 280, borderRadius: 24),
                    ),
                  ),
                ] else
                  RevealOnScroll(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ProfilePortrait(size: 300, borderRadius: 24, showAmbientGlow: false),
                        const SizedBox(width: 56),
                        Expanded(
                          child: SectionHeader(
                            eyebrow: 'About',
                            title: 'Engineering with\nintention.',
                            subtitle: AppConstants.aboutIntro,
                          ),
                        ),
                      ],
                    ),
                  ),
                const SizedBox(height: AppSpacing.xxl),
                const SectionDivider(),
                const SizedBox(height: AppSpacing.xl),
                RevealOnScroll(child: StatRow(stats: _repo.getStatistics())),
                const SizedBox(height: AppSpacing.xl),
                RevealOnScroll(
                  delay: const Duration(milliseconds: 120),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 22, horizontal: 28),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      gradient: AppColors.surfaceGradient,
                      border: Border.all(color: AppColors.borderAccent),
                    ),
                    child: Text(
                      _repo.getSkills().map((s) => s.name).join('   ·   '),
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            letterSpacing: 0.4,
                            color: AppColors.textSecondary,
                          ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
