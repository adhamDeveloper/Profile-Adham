import 'package:flutter/material.dart';
import 'package:page_adham/core/constants/app_constants.dart';
import 'package:page_adham/features/portfolio/data/repositories/portfolio_repository.dart';
import 'package:page_adham/theme/app_spacing.dart';
import 'package:page_adham/widgets/animated_elements.dart';
import 'package:page_adham/widgets/contact_form.dart';
import 'package:page_adham/widgets/reveal_on_scroll.dart';
import 'package:page_adham/widgets/section_header.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({required this.sectionKey, super.key});

  final GlobalKey sectionKey;
  static const _repo = PortfolioRepository();

  @override
  Widget build(BuildContext context) {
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
                const SectionHeader(
                  eyebrow: 'About',
                  title: 'Precision in every pixel.',
                  subtitle: AppConstants.aboutIntro,
                ),
                const SizedBox(height: AppSpacing.xl),
                RevealOnScroll(
                  child: StatRow(stats: _repo.getStatistics()),
                ),
                const SizedBox(height: AppSpacing.xl),
                RevealOnScroll(
                  delay: const Duration(milliseconds: 120),
                  child: Text(
                    _repo.getSkills().map((s) => s.name).join('   ·   '),
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          letterSpacing: 0.4,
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
