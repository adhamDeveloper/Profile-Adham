import 'package:flutter/material.dart';
import 'package:page_adham/core/utils/responsive.dart';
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
    final columns = Responsive.gridColumns(context, mobile: 1, tablet: 2, desktop: 3);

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
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: columns,
                    crossAxisSpacing: 20,
                    mainAxisSpacing: 20,
                    childAspectRatio: Responsive.isMobile(context) ? 1.15 : 1.05,
                  ),
                  itemCount: testimonials.length,
                  itemBuilder: (context, index) {
                    return RevealOnScroll(
                      delay: Duration(milliseconds: index * 90),
                      child: TestimonialCard(testimonial: testimonials[index]),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
