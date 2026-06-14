import 'package:flutter/material.dart';
import 'package:page_adham/features/portfolio/data/repositories/portfolio_repository.dart';
import 'package:page_adham/theme/app_motion.dart';
import 'package:page_adham/theme/app_spacing.dart';
import 'package:page_adham/widgets/contact_form.dart';
import 'package:page_adham/widgets/content_cards.dart';
import 'package:page_adham/widgets/nav_link.dart';
import 'package:page_adham/widgets/reveal_on_scroll.dart';
import 'package:page_adham/widgets/section_header.dart';

class ProjectsSection extends StatefulWidget {
  const ProjectsSection({required this.sectionKey, super.key});

  final GlobalKey sectionKey;

  @override
  State<ProjectsSection> createState() => _ProjectsSectionState();
}

class _ProjectsSectionState extends State<ProjectsSection> {
  static const _repo = PortfolioRepository();
  String _selectedCategory = 'All';

  @override
  Widget build(BuildContext context) {
    final categories = _repo.getProjectCategories();
    final projects = _selectedCategory == 'All'
        ? _repo.getProjects()
        : _repo.getProjects().where((p) => p.category == _selectedCategory).toList();

    return SectionContainer(
      sectionKey: widget.sectionKey,
      child: Padding(
        padding: AppSpacing.sectionPadding(context),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: AppSpacing.contentMaxWidth),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SectionHeader(
                  eyebrow: 'Selected work',
                  title: 'Products that endure.',
                  subtitle:
                      'A curated collection of Flutter applications — engineered for performance, designed for clarity.',
                ),
                const SizedBox(height: AppSpacing.lg),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: categories
                        .map(
                          (cat) => FilterPill(
                            label: cat,
                            selected: cat == _selectedCategory,
                            onTap: () => setState(() => _selectedCategory = cat),
                          ),
                        )
                        .toList(),
                  ),
                ),
                const SizedBox(height: AppSpacing.xl),
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 420),
                  switchInCurve: AppMotion.enter,
                  child: Column(
                    key: ValueKey(_selectedCategory),
                    children: [
                      for (var i = 0; i < projects.length; i++)
                        RevealOnScroll(
                          delay: Duration(milliseconds: i * 60),
                          child: ProjectCard(project: projects[i], index: i),
                        ),
                    ],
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
