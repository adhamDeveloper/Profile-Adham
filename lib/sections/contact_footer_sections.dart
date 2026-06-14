import 'package:flutter/material.dart';
import 'package:page_adham/core/constants/app_constants.dart';
import 'package:page_adham/core/utils/responsive.dart';
import 'package:page_adham/theme/app_colors.dart';
import 'package:page_adham/theme/app_motion.dart';
import 'package:page_adham/theme/app_spacing.dart';
import 'package:page_adham/widgets/contact_form.dart';
import 'package:page_adham/widgets/premium_button.dart';
import 'package:page_adham/widgets/reveal_on_scroll.dart';
import 'package:page_adham/widgets/section_header.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({required this.sectionKey, super.key});

  final GlobalKey sectionKey;

  Future<void> _launch(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) await launchUrl(uri);
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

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
                  eyebrow: 'Contact',
                  title: 'Begin a conversation.',
                  subtitle:
                      'Tell me about your product. I respond within one business day.',
                ),
                const SizedBox(height: AppSpacing.xl),
                Flex(
                  direction: isMobile ? Axis.vertical : Axis.horizontal,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: isMobile ? 0 : 2,
                      child: RevealOnScroll(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _ContactLine(
                              label: 'Email',
                              value: AppConstants.email,
                              onTap: () => _launch('mailto:${AppConstants.email}'),
                            ),
                            const SizedBox(height: AppSpacing.md),
                            _ContactLine(
                              label: 'Availability',
                              value: 'Remote · Worldwide',
                            ),
                            const SizedBox(height: AppSpacing.lg),
                            Wrap(
                              spacing: 12,
                              runSpacing: 12,
                              children: [
                                PremiumButton(
                                  label: 'GitHub',
                                  variant: PremiumButtonVariant.ghost,
                                  onPressed: () => _launch(AppConstants.githubUrl),
                                ),
                                PremiumButton(
                                  label: 'LinkedIn',
                                  variant: PremiumButtonVariant.ghost,
                                  onPressed: () => _launch(AppConstants.linkedInUrl),
                                ),
                                PremiumButton(
                                  label: 'Khamsat',
                                  variant: PremiumButtonVariant.ghost,
                                  onPressed: () => _launch(AppConstants.khamsatUrl),
                                ),
                                PremiumButton(
                                  label: 'Mostaql',
                                  variant: PremiumButtonVariant.ghost,
                                  onPressed: () => _launch(AppConstants.mostaqlUrl),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(width: isMobile ? 0 : 56, height: isMobile ? 40 : 0),
                    Expanded(
                      flex: isMobile ? 0 : 3,
                      child: const RevealOnScroll(
                        delay: Duration(milliseconds: 120),
                        child: ContactForm(),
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

class _ContactLine extends StatefulWidget {
  const _ContactLine({
    required this.label,
    required this.value,
    this.onTap,
  });

  final String label;
  final String value;
  final VoidCallback? onTap;

  @override
  State<_ContactLine> createState() => _ContactLineState();
}

class _ContactLineState extends State<_ContactLine> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.label, style: Theme.of(context).textTheme.labelLarge),
            const SizedBox(height: 6),
            AnimatedDefaultTextStyle(
              duration: AppMotion.fast,
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w400,
                letterSpacing: -0.2,
                color: _hovered ? AppColors.textPrimary : AppColors.textSecondary,
                decoration: widget.onTap != null && _hovered
                    ? TextDecoration.underline
                    : TextDecoration.none,
                decorationColor: AppColors.borderStrong,
              ),
              child: Text(widget.value),
            ),
          ],
        ),
      ),
    );
  }
}

class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  Future<void> _launch(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) await launchUrl(uri);
  }

  @override
  Widget build(BuildContext context) {
    final year = DateTime.now().year;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        Responsive.horizontalPadding(context),
        AppSpacing.lg,
        Responsive.horizontalPadding(context),
        AppSpacing.xl,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppSpacing.contentMaxWidth),
          child: Column(
            children: [
              const Divider(height: 1, color: AppColors.border),
              const SizedBox(height: AppSpacing.lg),
              Wrap(
                spacing: 28,
                runSpacing: 12,
                alignment: WrapAlignment.center,
                children: [
                  _FooterLink(label: 'GitHub', onTap: () => _launch(AppConstants.githubUrl)),
                  _FooterLink(label: 'LinkedIn', onTap: () => _launch(AppConstants.linkedInUrl)),
                  _FooterLink(label: 'Khamsat', onTap: () => _launch(AppConstants.khamsatUrl)),
                  _FooterLink(label: 'Mostaql', onTap: () => _launch(AppConstants.mostaqlUrl)),
                  _FooterLink(
                    label: 'Email',
                    onTap: () => _launch('mailto:${AppConstants.email}'),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                '© $year ${AppConstants.name}',
                style: Theme.of(context).textTheme.labelMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FooterLink extends StatefulWidget {
  const _FooterLink({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  State<_FooterLink> createState() => _FooterLinkState();
}

class _FooterLinkState extends State<_FooterLink> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Text(
          widget.label,
          style: TextStyle(
            fontSize: 13,
            color: _hovered ? AppColors.textPrimary : AppColors.textMuted,
          ),
        ),
      ),
    );
  }
}
