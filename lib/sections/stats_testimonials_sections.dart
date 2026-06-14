import 'package:flutter/material.dart';
import 'package:page_adham/features/portfolio/data/repositories/portfolio_repository.dart';
import 'package:page_adham/theme/app_spacing.dart';
import 'package:page_adham/widgets/contact_form.dart';
import 'package:page_adham/widgets/content_cards.dart';
import 'package:page_adham/widgets/reveal_on_scroll.dart';
import 'package:page_adham/widgets/section_header.dart';

class TestimonialsSection extends StatelessWidget {
  const TestimonialsSection({required this.sectionKey, super.key});

  final GlobalKey sectionKey;
  static const _repo = PortfolioRepository();

  @override
  Widget build(BuildContext context) {
    final testimonials = _repo.getTestimonials();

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
                  eyebrow: 'Perspectives',
                  title: 'Trusted by teams who care about craft.',
                ),
                const SizedBox(height: AppSpacing.xl),
                Column(
                  children: [
                    for (var i = 0; i < testimonials.length; i++)
                      Padding(
                        padding: EdgeInsets.only(
                          bottom: i < testimonials.length - 1 ? AppSpacing.md : 0,
                        ),
                        child: RevealOnScroll(
                          delay: Duration(milliseconds: i * 90),
                          child: TestimonialCard(testimonial: testimonials[i]),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
