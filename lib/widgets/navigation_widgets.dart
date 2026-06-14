import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:page_adham/core/constants/app_constants.dart';
import 'package:page_adham/core/utils/responsive.dart';
import 'package:page_adham/core/utils/scroll_utils.dart';
import 'package:page_adham/theme/app_colors.dart';
import 'package:page_adham/theme/app_motion.dart';
import 'package:page_adham/widgets/luxury_surface.dart';
import 'package:page_adham/widgets/nav_link.dart';
import 'package:page_adham/widgets/profile_portrait.dart';

class StickyNavbar extends StatefulWidget {
  const StickyNavbar({
    required this.scrollController,
    required this.menuOpen,
    required this.onMenuToggle,
    super.key,
  });

  final ScrollController scrollController;
  final bool menuOpen;
  final VoidCallback onMenuToggle;

  @override
  State<StickyNavbar> createState() => _StickyNavbarState();
}

class _StickyNavbarState extends State<StickyNavbar> {
  bool _scrolled = false;

  @override
  void initState() {
    super.initState();
    widget.scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    widget.scrollController.removeListener(_onScroll);
    super.dispose();
  }

  void _onScroll() {
    final controller = widget.scrollController;
    if (!controller.hasClients) return;
    final scrolled = controller.offset > 24;
    if (scrolled != _scrolled) setState(() => _scrolled = scrolled);
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    final bar = AnimatedContainer(
      duration: AppMotion.medium,
      curve: AppMotion.ease,
      padding: EdgeInsets.symmetric(
        horizontal: Responsive.horizontalPadding(context),
        vertical: 14,
      ),
      decoration: BoxDecoration(
        color: _scrolled
            ? AppColors.background.withValues(alpha: 0.78)
            : Colors.transparent,
        border: Border(
          bottom: BorderSide(
            color: _scrolled ? AppColors.borderAccent : Colors.transparent,
          ),
        ),
      ),
      child: Row(
        children: [
          Semantics(
            header: true,
            child: GestureDetector(
              onTap: () => navigateToSection(SectionIds.hero),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const ProfileAvatar(size: 34),
                  const SizedBox(width: 12),
                  Text(
                    AppConstants.name.split(' ').first,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          letterSpacing: -0.3,
                        ),
                  ),
                ],
              ),
            ),
          ),
          const Spacer(),
          if (!isMobile)
            Row(children: NavItems.items.map((i) => NavLink(label: i['label']!, sectionId: i['id']!)).toList()),
          if (isMobile)
            IconButton(
              tooltip: 'Menu',
              onPressed: widget.onMenuToggle,
              icon: Icon(
                widget.menuOpen ? Icons.close : Icons.menu,
                size: 20,
                color: AppColors.textSecondary,
              ),
            ),
        ],
      ),
    );

    if (!_scrolled) return bar;

    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: bar,
      ),
    );
  }
}

class MobileNavDrawer extends StatelessWidget {
  const MobileNavDrawer({
    required this.isOpen,
    required this.onClose,
    super.key,
  });

  final bool isOpen;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    return AnimatedSize(
      duration: AppMotion.medium,
      curve: AppMotion.ease,
      child: isOpen
          ? Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 20),
              child: LuxurySurface(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Column(
                  children: NavItems.items
                      .map(
                        (item) => ListTile(
                          title: Text(
                            item['label']!,
                            style: const TextStyle(fontSize: 17),
                          ),
                          onTap: () {
                            onClose();
                            navigateToSection(item['id']!);
                          },
                        ),
                      )
                      .toList(),
                ),
              ),
            )
          : const SizedBox.shrink(),
    );
  }
}

class ScrollProgressIndicator extends StatefulWidget {
  const ScrollProgressIndicator({required this.scrollController, super.key});

  final ScrollController scrollController;

  @override
  State<ScrollProgressIndicator> createState() => _ScrollProgressIndicatorState();
}

class _ScrollProgressIndicatorState extends State<ScrollProgressIndicator> {
  @override
  void initState() {
    super.initState();
    widget.scrollController.addListener(_onScroll);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    widget.scrollController.removeListener(_onScroll);
    super.dispose();
  }

  void _onScroll() {
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    if (!_isScrollReady(widget.scrollController)) {
      return const SizedBox.shrink();
    }

    final position = widget.scrollController.position;
    final max = position.maxScrollExtent;
    final progress = max > 0 ? position.pixels / max : 0.0;

    return Align(
      alignment: Alignment.topCenter,
      child: FractionallySizedBox(
        widthFactor: progress.clamp(0.0, 1.0),
        child: const DecoratedBox(
          decoration: BoxDecoration(gradient: AppColors.progressGradient),
          child: SizedBox(height: 2),
        ),
      ),
    );
  }
}

bool _isScrollReady(ScrollController controller) {
  if (!controller.hasClients) return false;
  final position = controller.position;
  return position.hasContentDimensions && position.hasPixels;
}

class FloatingScrollTop extends StatelessWidget {
  const FloatingScrollTop({
    required this.scrollController,
    required this.visible,
    super.key,
  });

  final ScrollController scrollController;
  final bool visible;

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      opacity: visible ? 1 : 0,
      duration: AppMotion.medium,
      child: IgnorePointer(
        ignoring: !visible,
        child: GestureDetector(
          onTap: () => scrollController.animateTo(
            0,
            duration: const Duration(milliseconds: 900),
            curve: AppMotion.enter,
          ),
          child: Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: AppColors.surfaceGradient,
              border: Border.all(color: AppColors.borderAccent),
              boxShadow: [
                BoxShadow(
                  color: AppColors.accent.withValues(alpha: 0.15),
                  blurRadius: 16,
                ),
              ],
            ),
            child: const Icon(Icons.arrow_upward, size: 18, color: AppColors.accent),
          ),
        ),
      ),
    );
  }
}
