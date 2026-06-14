import 'package:flutter/material.dart';
import 'package:page_adham/core/services/analytics_service.dart';
import 'package:page_adham/features/portfolio/domain/models/portfolio_models.dart';
import 'package:page_adham/theme/app_colors.dart';
import 'package:page_adham/theme/app_motion.dart';
import 'package:page_adham/theme/app_spacing.dart';
import 'package:page_adham/widgets/luxury_surface.dart';
import 'package:page_adham/widgets/premium_button.dart';
import 'package:url_launcher/url_launcher.dart';

class ProjectCard extends StatefulWidget {
  const ProjectCard({required this.project, super.key});

  final ProjectModel project;

  @override
  State<ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<ProjectCard> {
  bool _hovered = false;

  Future<void> _launch(String? url) async {
    if (url == null) return;
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: AppMotion.medium,
        curve: AppMotion.ease,
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: _hovered ? AppColors.borderStrong : AppColors.border,
            ),
          ),
        ),
        padding: const EdgeInsets.only(bottom: AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.project.category.toUpperCase(),
              style: Theme.of(context).textTheme.labelLarge,
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(widget.project.title, style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: AppSpacing.sm),
            Text(
              widget.project.description,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              widget.project.technologies.join('  ·  '),
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: AppColors.textMuted,
                    letterSpacing: 0.2,
                  ),
            ),
            const SizedBox(height: AppSpacing.md),
            Row(
              children: [
                if (widget.project.demoUrl != null)
                  PremiumButton(
                    label: 'View',
                    variant: PremiumButtonVariant.ghost,
                    onPressed: () {
                      AnalyticsService.instance.logProjectView(widget.project.id);
                      _launch(widget.project.demoUrl);
                    },
                  ),
                if (widget.project.githubUrl != null) ...[
                  const SizedBox(width: 8),
                  PremiumButton(
                    label: 'Source',
                    variant: PremiumButtonVariant.ghost,
                    onPressed: () => _launch(widget.project.githubUrl),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class TimelineItem extends StatelessWidget {
  const TimelineItem({
    required this.experience,
    required this.isLast,
    super.key,
  });

  final ExperienceModel experience;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: isLast ? 0 : AppSpacing.lg),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              experience.period,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: AppColors.textSecondary,
                  ),
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(experience.role, style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 4),
                Text(
                  experience.company,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.textMuted,
                      ),
                ),
                const SizedBox(height: 10),
                Text(experience.description, style: Theme.of(context).textTheme.bodyLarge),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ServiceCard extends StatefulWidget {
  const ServiceCard({required this.service, super.key});

  final ServiceModel service;

  @override
  State<ServiceCard> createState() => _ServiceCardState();
}

class _ServiceCardState extends State<ServiceCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: AppMotion.fast,
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: _hovered ? AppColors.borderStrong : AppColors.border,
            ),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.service.title, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            Text(widget.service.description, style: Theme.of(context).textTheme.bodyLarge),
          ],
        ),
      ),
    );
  }
}

class TestimonialCard extends StatelessWidget {
  const TestimonialCard({required this.testimonial, super.key});

  final TestimonialModel testimonial;

  @override
  Widget build(BuildContext context) {
    return LuxurySurface(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '“${testimonial.content}”',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontSize: 19,
                  height: 1.6,
                  color: AppColors.textPrimary,
                ),
          ),
          const SizedBox(height: AppSpacing.md),
          Text(testimonial.name, style: Theme.of(context).textTheme.titleMedium),
          Text(testimonial.role, style: Theme.of(context).textTheme.bodyMedium),
        ],
      ),
    );
  }
}
