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
import 'package:page_adham/widgets/section_shell.dart';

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
    if (!_scrollController.hasClients) return;
    final position = _scrollController.position;
    if (!position.hasContentDimensions) return;
    final show = _scrollController.offset > 500;
    if (show != _showFab) setState(() => _showFab = show);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  double _navbarHeight(BuildContext context) {
    if (Responsive.isMobile(context) && _menuOpen) return NavBarLayout.mobileMenuHeight;
    return NavBarLayout.barHeight;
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
                      SectionShell(washIndex: 0, showTopLine: true, child: AboutSection(sectionKey: _keys[SectionIds.about]!)),
                      SectionShell(washIndex: 1, child: TechStackSection(sectionKey: _keys[SectionIds.techStack]!)),
                      SectionShell(washIndex: 2, child: ProjectsSection(sectionKey: _keys[SectionIds.projects]!)),
                      SectionShell(washIndex: 0, child: ExperienceSection(sectionKey: _keys[SectionIds.experience]!)),
                      SectionShell(washIndex: 1, child: ServicesSection(sectionKey: _keys[SectionIds.services]!)),
                      SectionShell(washIndex: 2, child: TestimonialsSection(sectionKey: _keys[SectionIds.testimonials]!)),
                      SectionShell(washIndex: 0, child: ContactSection(sectionKey: _keys[SectionIds.contact]!)),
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
    return SizedBox(
      height: height,
      child: Material(color: Colors.transparent, child: child),
    );
  }

  @override
  bool shouldRebuild(covariant _NavbarDelegate oldDelegate) =>
      oldDelegate.height != height;
}
