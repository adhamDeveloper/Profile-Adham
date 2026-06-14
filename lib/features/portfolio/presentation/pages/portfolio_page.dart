import 'package:flutter/material.dart';
import 'package:page_adham/core/constants/app_constants.dart';
import 'package:page_adham/core/utils/responsive.dart';
import 'package:page_adham/core/utils/scroll_utils.dart';
import 'package:page_adham/sections/about_section.dart';
import 'package:page_adham/sections/contact_footer_sections.dart';
import 'package:page_adham/sections/experience_services_sections.dart';
import 'package:page_adham/sections/hero_section.dart';
import 'package:page_adham/sections/projects_section.dart';
import 'package:page_adham/sections/stats_testimonials_sections.dart';
import 'package:page_adham/sections/tech_stack_section.dart';
import 'package:page_adham/widgets/navigation_widgets.dart';

class PortfolioPage extends StatefulWidget {
  const PortfolioPage({super.key});

  @override
  State<PortfolioPage> createState() => _PortfolioPageState();
}

class _PortfolioPageState extends State<PortfolioPage> {
  final _scrollController = ScrollController();
  bool _showFab = false;
  bool _menuOpen = false;

  late final Map<String, GlobalKey> _keys = {
    SectionIds.hero: GlobalKey(),
    SectionIds.about: GlobalKey(),
    SectionIds.techStack: GlobalKey(),
    SectionIds.projects: GlobalKey(),
    SectionIds.experience: GlobalKey(),
    SectionIds.services: GlobalKey(),
    SectionIds.testimonials: GlobalKey(),
    SectionIds.contact: GlobalKey(),
  };

  @override
  void initState() {
    super.initState();
    _keys.forEach((id, key) => sectionKeys[id] = key);
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    final show = _scrollController.offset > 500;
    if (show != _showFab) setState(() => _showFab = show);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  double _navbarHeight(BuildContext context) {
    if (Responsive.isMobile(context) && _menuOpen) return 280;
    return 64;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          CustomScrollView(
            controller: _scrollController,
            physics: const BouncingScrollPhysics(
              parent: AlwaysScrollableScrollPhysics(),
            ),
            slivers: [
              SliverPersistentHeader(
                pinned: true,
                delegate: _NavbarDelegate(
                  height: _navbarHeight(context),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      StickyNavbar(
                        scrollController: _scrollController,
                        menuOpen: _menuOpen,
                        onMenuToggle: () => setState(() => _menuOpen = !_menuOpen),
                      ),
                      if (Responsive.isMobile(context))
                        MobileNavDrawer(
                          isOpen: _menuOpen,
                          onClose: () => setState(() => _menuOpen = false),
                        ),
                    ],
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: FocusTraversalGroup(
                  policy: OrderedTraversalPolicy(),
                  child: Column(
                    children: [
                      HeroSection(sectionKey: _keys[SectionIds.hero]!),
                      AboutSection(sectionKey: _keys[SectionIds.about]!),
                      TechStackSection(sectionKey: _keys[SectionIds.techStack]!),
                      ProjectsSection(sectionKey: _keys[SectionIds.projects]!),
                      ExperienceSection(sectionKey: _keys[SectionIds.experience]!),
                      ServicesSection(sectionKey: _keys[SectionIds.services]!),
                      TestimonialsSection(sectionKey: _keys[SectionIds.testimonials]!),
                      ContactSection(sectionKey: _keys[SectionIds.contact]!),
                      const FooterSection(),
                    ],
                  ),
                ),
              ),
            ],
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: ScrollProgressIndicator(scrollController: _scrollController),
          ),
          Positioned(
            right: 28,
            bottom: 28,
            child: FloatingScrollTop(
              scrollController: _scrollController,
              visible: _showFab,
            ),
          ),
        ],
      ),
    );
  }
}

class _NavbarDelegate extends SliverPersistentHeaderDelegate {
  _NavbarDelegate({required this.child, required this.height});

  final Widget child;
  final double height;

  @override
  double get minExtent => height;

  @override
  double get maxExtent => height;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Material(color: Colors.transparent, child: child);
  }

  @override
  bool shouldRebuild(covariant _NavbarDelegate oldDelegate) =>
      oldDelegate.height != height;
}
