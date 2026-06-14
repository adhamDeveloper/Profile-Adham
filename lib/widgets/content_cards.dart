import 'package:flutter/material.dart';
import 'package:page_adham/core/services/analytics_service.dart';
import 'package:page_adham/core/utils/responsive.dart';
import 'package:page_adham/features/portfolio/domain/models/portfolio_models.dart';
import 'package:page_adham/theme/app_colors.dart';
import 'package:page_adham/theme/app_motion.dart';
import 'package:page_adham/theme/app_spacing.dart';
import 'package:page_adham/widgets/luxury_surface.dart';
import 'package:page_adham/widgets/premium_button.dart';
import 'package:url_launcher/url_launcher.dart';

class ProjectCard extends StatefulWidget {
  const ProjectCard({required this.project, required this.index, super.key});

  final ProjectModel project;
  final int index;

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
    final number = (widget.index + 1).toString().padLeft(2, '0');

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: AppMotion.medium,
        curve: AppMotion.ease,
        margin: const EdgeInsets.only(bottom: AppSpacing.md),
        transform: Matrix4.translationValues(0, _hovered ? -4.0 : 0, 0),
        child: LuxurySurface(
          interactive: true,
          accentBorder: _hovered,
          padding: const EdgeInsets.all(32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    number,
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          fontSize: 13,
                          color: AppColors.accent,
                        ),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(980),
                      border: Border.all(color: AppColors.border),
                      color: AppColors.backgroundElevated,
                    ),
                    child: Text(
                      widget.project.category,
                      style: Theme.of(context).textTheme.labelMedium,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              Text(widget.project.title, style: Theme.of(context).textTheme.headlineMedium),
              const SizedBox(height: AppSpacing.sm),
              Text(
                widget.project.description,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: AppSpacing.md),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: widget.project.technologies
                    .map(
                      (t) => Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Text(t, style: Theme.of(context).textTheme.labelMedium),
                      ),
                    )
                    .toList(),
              ),
              const SizedBox(height: AppSpacing.lg),
              Row(
                children: [
                  if (widget.project.demoUrl != null)
                    PremiumButton(
                      label: 'Live demo',
                      onPressed: () {
                        AnalyticsService.instance.logProjectView(widget.project.id);
                        _launch(widget.project.demoUrl);
                      },
                    ),
                  if (widget.project.githubUrl != null) ...[
                    const SizedBox(width: 10),
                    PremiumButton(
                      label: 'Source',
                      variant: PremiumButtonVariant.secondary,
                      onPressed: () => _launch(widget.project.githubUrl),
                    ),
                  ],
                ],
              ),
            ],
          ),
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
      child: LuxurySurface(
        padding: const EdgeInsets.all(28),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 12,
              height: 12,
              margin: const EdgeInsets.only(top: 6),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: AppColors.brandGradient,
              ),
            ),
            const SizedBox(width: 24),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    experience.period,
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          color: AppColors.accent,
                          letterSpacing: 1.2,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text(experience.role, style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 4),
                  Text(
                    experience.company,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.textMuted,
                        ),
                  ),
                  const SizedBox(height: 12),
                  Text(experience.description, style: Theme.of(context).textTheme.bodyLarge),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ServiceCard extends StatefulWidget {
  const ServiceCard({required this.service, required this.index, super.key});

  final ServiceModel service;
  final int index;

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
        margin: const EdgeInsets.only(bottom: AppSpacing.md),
        child: LuxurySurface(
          interactive: true,
          accentBorder: _hovered,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  gradient: _hovered ? AppColors.brandGradient : AppColors.surfaceGradient,
                  border: Border.all(color: AppColors.border),
                ),
                child: Icon(
                  widget.service.icon,
                  size: 20,
                  color: _hovered ? Colors.white : AppColors.accent,
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(widget.service.title, style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: 8),
                    Text(widget.service.description, style: Theme.of(context).textTheme.bodyLarge),
                  ],
                ),
              ),
            ],
          ),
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
      accentBorder: true,
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 36),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '“',
            style: TextStyle(
              fontSize: 48,
              height: 0.8,
              foreground: Paint()
                ..shader = AppColors.brandGradient.createShader(const Rect.fromLTWH(0, 0, 60, 60)),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            testimonial.content,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontSize: Responsive.isMobile(context) ? 17 : 19,
                  height: 1.6,
                  color: AppColors.textPrimary,
                ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Container(height: 1, color: AppColors.border),
          const SizedBox(height: AppSpacing.md),
          Text(testimonial.name, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 4),
          Text(testimonial.role, style: Theme.of(context).textTheme.bodyMedium),
        ],
      ),
    );
  }
}
