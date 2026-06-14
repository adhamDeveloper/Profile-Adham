import 'package:flutter/material.dart';
import 'package:page_adham/theme/app_colors.dart';

/// Wraps sections with subtle gradient atmosphere.
class SectionShell extends StatelessWidget {
  const SectionShell({
    required this.child,
    this.washIndex = 0,
    this.showTopLine = false,
    super.key,
  });

  final Widget child;
  final int washIndex;
  final bool showTopLine;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(gradient: AppColors.sectionWash(washIndex)),
          ),
        ),
        if (showTopLine)
          const Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: AppColors.brandGradientHorizontal,
              ),
              child: SizedBox(height: 1),
            ),
          ),
        child,
      ],
    );
  }
}
