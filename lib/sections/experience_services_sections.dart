import 'package:flutter/material.dart';
import 'package:page_adham/features/portfolio/data/repositories/portfolio_repository.dart';
import 'package:page_adham/theme/app_spacing.dart';
import 'package:page_adham/widgets/contact_form.dart';
import 'package:page_adham/widgets/content_cards.dart';
import 'package:page_adham/widgets/reveal_on_scroll.dart';
import 'package:page_adham/widgets/section_header.dart';

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({required this.sectionKey, super.key});

  final GlobalKey sectionKey;
  static const _repo = PortfolioRepository();

  @override
  Widget build(BuildContext context) {
    final experience = _repo.getExperience();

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
                  eyebrow: 'Experience',
                  title: 'A measured ascent.',
                ),
                const SizedBox(height: AppSpacing.xl),
                for (var i = 0; i < experience.length; i++)
                  RevealOnScroll(
                    delay: Duration(milliseconds: i * 80),
                    child: TimelineItem(
                      experience: experience[i],
                      isLast: i == experience.length - 1,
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

class ServicesSection extends StatelessWidget {
  const ServicesSection({required this.sectionKey, super.key});

  final GlobalKey sectionKey;
  static const _repo = PortfolioRepository();

  @override
  Widget build(BuildContext context) {
    final services = _repo.getServices();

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
                  eyebrow: 'Capabilities',
                  title: 'What I bring to your product.',
                ),
                const SizedBox(height: AppSpacing.xl),
                for (var i = 0; i < services.length; i++)
                  RevealOnScroll(
                    delay: Duration(milliseconds: i * 70),
                    child: ServiceCard(service: services[i], index: i),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
