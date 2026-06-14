import 'package:flutter/material.dart';
import 'package:page_adham/core/utils/responsive.dart';
import 'package:page_adham/features/portfolio/data/repositories/portfolio_repository.dart';
import 'package:page_adham/theme/app_spacing.dart';
import 'package:page_adham/widgets/contact_form.dart';
import 'package:page_adham/widgets/reveal_on_scroll.dart';
import 'package:page_adham/widgets/section_header.dart';

class TechStackSection extends StatelessWidget {
  const TechStackSection({required this.sectionKey, super.key});

  final GlobalKey sectionKey;
  static const _repo = PortfolioRepository();

  @override
  Widget build(BuildContext context) {
    final tech = _repo.getTechStack();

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
                  eyebrow: 'Expertise',
                  title: 'The stack behind the work.',
                ),
                const SizedBox(height: AppSpacing.xl),
                RevealOnScroll(
                  child: Wrap(
                    spacing: Responsive.isMobile(context) ? 20 : 36,
                    runSpacing: 20,
                    children: tech
                        .map(
                          (t) => Text(
                            t.name,
                            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                  fontWeight: FontWeight.w400,
                                  color: Theme.of(context)
                                      .textTheme
                                      .headlineSmall
                                      ?.color
                                      ?.withValues(alpha: 0.85),
                                ),
                          ),
                        )
                        .toList(),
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
