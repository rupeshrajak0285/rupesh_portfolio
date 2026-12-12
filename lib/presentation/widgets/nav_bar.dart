import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_colors.dart';
import '../../core/utils/responsive.dart';
import '../../core/utils/url_utils.dart';
import '../../data/portfolio_data.dart';
import '../providers/nav_provider.dart';
import 'buttons.dart';
import 'pressable.dart';

class NavBar extends StatelessWidget {
  const NavBar({super.key, required this.onMenuTap});
  final VoidCallback onMenuTap;

  @override
  Widget build(BuildContext context) {
    // Only the pieces that depend on scroll state listen to it; the progress
    // bar below has its own selector so per-frame scroll ticks stay cheap.
    final scrolled = context.select((NavProvider n) => n.scrolled);
    final nav = context.read<NavProvider>();
    final isDesktop = Responsive.isDesktop(context);
    final compact = MediaQuery.sizeOf(context).width < 1400;

    final bar = AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      height: scrolled ? 68 : 84,
      decoration: BoxDecoration(
        color: scrolled ? AppColors.background.withValues(alpha: .72) : Colors.transparent,
        border: Border(bottom: BorderSide(color: scrolled ? AppColors.border : Colors.transparent)),
      ),
      child: Column(
        children: [
          Expanded(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: Responsive.maxContentWidth),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: Responsive.horizontalPadding(context)),
                  child: Row(
                    children: [
                      _Logo(onTap: () => nav.scrollTo(NavSection.home)),
                      const Spacer(),
                      if (isDesktop) ...[
                        for (final s in NavSection.values)
                          if (!compact || s.essential) _NavItem(section: s, compact: compact),
                        const SizedBox(width: 16),
                        OutlineButton(
                          label: 'Resume',
                          icon: FontAwesomeIcons.fileArrowDown.data,
                          onPressed: () => UrlUtils.openResume(),
                        ),
                        const SizedBox(width: 8),
                        PrimaryButton(
                          label: "Let's Talk",
                          onPressed: () => nav.openContactForm(),
                        ),
                      ] else
                        IconButton(
                          onPressed: onMenuTap,
                          tooltip: 'Menu',
                          icon: const Icon(Icons.menu_rounded, color: AppColors.textPrimary, size: 28),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const _ProgressBar(),
        ],
      ),
    );

    // The blur is only worth paying for once content scrolls under the bar.
    if (!scrolled) return bar;
    return ClipRect(
      child: BackdropFilter(filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16), child: bar),
    );
  }
}

class _ProgressBar extends StatelessWidget {
  const _ProgressBar();

  @override
  Widget build(BuildContext context) {
    final progress = context.select((NavProvider n) => n.progress);
    return SizedBox(
      height: 2,
      child: Align(
        alignment: Alignment.centerLeft,
        child: FractionallySizedBox(
          widthFactor: progress,
          child: const DecoratedBox(decoration: BoxDecoration(gradient: AppColors.heroGradient)),
        ),
      ),
    );
  }
}

class _Logo extends StatelessWidget {
  const _Logo({required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: onTap,
      semanticLabel: 'Home',
      ringRadius: 11,
      builder: (context, s) => Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              gradient: AppColors.primaryGradient,
              borderRadius: BorderRadius.circular(11),
              boxShadow: [BoxShadow(color: AppColors.primary.withValues(alpha: s.highlighted ? .6 : .4), blurRadius: 16)],
            ),
            alignment: Alignment.center,
            child: const Text('R', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 20)),
          ),
          const SizedBox(width: 12),
          Text.rich(
            TextSpan(children: [
              const TextSpan(text: '<', style: TextStyle(color: AppColors.primary)),
              const TextSpan(text: 'Rupesh'),
              const TextSpan(text: ' />', style: TextStyle(color: AppColors.primary)),
            ]),
            style: GoogleFonts.jetBrainsMono(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
          ),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({required this.section, required this.compact});
  final NavSection section;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final active = context.select((NavProvider n) => n.active == section);
    final nav = context.read<NavProvider>();
    return Pressable(
      onTap: () => nav.scrollTo(section),
      semanticLabel: section.label,
      ringRadius: 8,
      builder: (context, s) {
        final highlighted = active || s.highlighted;
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: compact ? 10 : 14, vertical: 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 200),
                style: TextStyle(
                  color: highlighted ? AppColors.textPrimary : AppColors.textSecondary,
                  fontWeight: FontWeight.w600,
                  fontSize: compact ? 14 : 14.5,
                  fontFamily: Theme.of(context).textTheme.bodyMedium?.fontFamily,
                ),
                child: Text(section.label),
              ),
              const SizedBox(height: 4),
              AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                curve: Curves.easeOut,
                height: 2,
                width: active ? 18 : (s.highlighted ? 10 : 0),
                decoration: BoxDecoration(gradient: AppColors.primaryGradient, borderRadius: BorderRadius.circular(2)),
              ),
            ],
          ),
        );
      },
    );
  }
}

/// Full-screen drawer used on tablet / mobile.
class MobileMenu extends StatelessWidget {
  const MobileMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final nav = context.read<NavProvider>();
    return Drawer(
      backgroundColor: AppColors.surface,
      width: 300,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 20, 12, 8),
              child: Row(
                children: [
                  Text('Menu', style: Theme.of(context).textTheme.titleLarge),
                  const Spacer(),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    tooltip: 'Close menu',
                    icon: const Icon(Icons.close_rounded, color: AppColors.textSecondary),
                  ),
                ],
              ),
            ),
            const Divider(color: AppColors.border, height: 1),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.fromLTRB(28, 8, 28, 8),
              child: Row(
                children: [
                  Container(width: 8, height: 8, decoration: const BoxDecoration(color: AppColors.success, shape: BoxShape.circle)),
                  const SizedBox(width: 8),
                  const Text(PortfolioData.availability, style: TextStyle(color: AppColors.success, fontWeight: FontWeight.w600, fontSize: 13)),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  for (final s in NavSection.values)
                    ListTile(
                      contentPadding: const EdgeInsets.symmetric(horizontal: 28),
                      title: Text(
                        s.label,
                        style: TextStyle(
                          color: nav.active == s ? AppColors.secondary : AppColors.textPrimary,
                          fontWeight: FontWeight.w600,
                          fontSize: 17,
                        ),
                      ),
                      onTap: () {
                        Navigator.of(context).pop();
                        Future.delayed(const Duration(milliseconds: 250), () => nav.scrollTo(s));
                      },
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  PrimaryButton(
                    label: 'Download Resume',
                    icon: FontAwesomeIcons.fileArrowDown.data,
                    onPressed: () => UrlUtils.openResume(),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      for (final s in PortfolioData.socials)
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 6),
                          child: SocialIconButton(icon: s.icon, tooltip: s.label, size: 40, onTap: () => UrlUtils.open(s.url)),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
