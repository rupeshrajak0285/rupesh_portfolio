import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_colors.dart';
import '../../core/utils/responsive.dart';
import '../../core/utils/url_utils.dart';
import '../../data/portfolio_data.dart';
import '../providers/nav_provider.dart';
import '../sections/hero_section.dart' show AvailabilityLine;
import 'buttons.dart';
import 'pressable.dart';

/// Floating bar: name on the left, sections in the middle, actions on the right.
class NavBar extends StatelessWidget {
  const NavBar({super.key, required this.onMenuTap, required this.onSearch});
  final VoidCallback onMenuTap;
  final VoidCallback onSearch;

  @override
  Widget build(BuildContext context) {
    final nav = context.read<NavProvider>();
    final width = MediaQuery.sizeOf(context).width;
    final isDesktop = Responsive.isDesktop(context);
    final logo = _Pill(
      padding: const EdgeInsets.fromLTRB(7, 7, 18, 7),
      child: _Logo(onTap: () => nav.scrollTo(NavSection.home), subtitle: width >= 1280),
    );

    return Stack(
      children: [
        // Fades the page out behind the pills.
        const Positioned.fill(
          child: IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0xF209090B), Color(0xCC09090B), Color(0x0009090B)],
                  stops: [0, .6, 1],
                ),
              ),
            ),
          ),
        ),
        const _ProgressBar(),
        Center(
          heightFactor: 1,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: Responsive.maxContentWidth),
            child: Padding(
              padding: EdgeInsets.fromLTRB(Responsive.horizontalPadding(context), 16, Responsive.horizontalPadding(context), 22),
              child: isDesktop
                  // Equal sides keep the middle centred; each part shrinks if it must.
                  ? Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          flex: 3,
                          child: FittedBox(fit: BoxFit.scaleDown, alignment: Alignment.centerLeft, child: logo),
                        ),
                        Flexible(
                          flex: 6,
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: _Pill(
                              padding: const EdgeInsets.all(6),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  for (final s in NavSection.values)
                                    if (s.inBar(compact: width < 1500)) _NavItem(section: s),
                                ],
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 3,
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            alignment: Alignment.centerRight,
                            child: _Pill(
                              padding: const EdgeInsets.all(6),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  if (width >= 1280) _SearchButton(onTap: onSearch),
                                  _TextAction(label: 'Resume', onTap: UrlUtils.openResume),
                                  _TextAction(label: "Let's talk", filled: true, onTap: () => nav.openContactForm()),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    )
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: FittedBox(fit: BoxFit.scaleDown, alignment: Alignment.centerLeft, child: logo),
                        ),
                        const SizedBox(width: 12),
                        _Pill(
                          padding: const EdgeInsets.all(3),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              _SearchButton(onTap: onSearch),
                              IconButton(
                                onPressed: onMenuTap,
                                tooltip: 'Menu',
                                icon: const Icon(Icons.menu_rounded, color: AppColors.textPrimary, size: 24),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
            ),
          ),
        ),
      ],
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill({required this.child, required this.padding});
  final Widget child;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) => Container(
    padding: padding,
    decoration: BoxDecoration(
      color: const Color(0xF5111114),
      borderRadius: BorderRadius.circular(999),
      border: Border.all(color: AppColors.borderStrong),
      boxShadow: const [BoxShadow(color: Color(0x59000000), blurRadius: 24, offset: Offset(0, 8))],
    ),
    child: child,
  );
}

class _SearchButton extends StatelessWidget {
  const _SearchButton({required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final apple = switch (Theme.of(context).platform) {
      TargetPlatform.macOS || TargetPlatform.iOS => true,
      _ => false,
    };
    return IconButton(
      onPressed: onTap,
      tooltip: 'Search (${apple ? '⌘K' : 'Ctrl K'})',
      icon: const Icon(Icons.search_rounded, color: AppColors.textPrimary, size: 21),
    );
  }
}

class _TextAction extends StatelessWidget {
  const _TextAction({required this.label, required this.onTap, this.filled = false});
  final String label;
  final VoidCallback onTap;
  final bool filled;

  @override
  Widget build(BuildContext context) => Pressable(
    onTap: onTap,
    semanticLabel: label,
    ringRadius: 999,
    builder: (context, s) => AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 11),
      decoration: BoxDecoration(
        color: filled ? (s.highlighted ? AppColors.secondary : AppColors.primary) : (s.highlighted ? AppColors.surfaceElevated : Colors.transparent),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: TextStyle(color: filled ? AppColors.onPrimary : AppColors.textPrimary, fontWeight: filled ? FontWeight.w700 : FontWeight.w600, fontSize: 14.5),
      ),
    ),
  );
}

/// Reading progress along the top edge of the window.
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
          child: const ColoredBox(color: AppColors.primary, child: SizedBox.expand()),
        ),
      ),
    );
  }
}

class _Logo extends StatelessWidget {
  const _Logo({required this.onTap, required this.subtitle});
  final VoidCallback onTap;
  final bool subtitle;

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: onTap,
      semanticLabel: '${PortfolioData.name}, back to top',
      ringRadius: 999,
      builder: (context, s) => Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
            alignment: Alignment.center,
            child: Text(
              'RR',
              textScaler: TextScaler.noScaling,
              style: Theme.of(context).textTheme.titleLarge!.copyWith(color: AppColors.onPrimary, fontWeight: FontWeight.w700, fontSize: 15),
            ),
          ),
          const SizedBox(width: 11),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(PortfolioData.name, style: Theme.of(context).textTheme.titleLarge!.copyWith(fontSize: 15.5, height: 1.2)),
              if (subtitle) const Text(PortfolioData.role, style: TextStyle(color: AppColors.textSecondary, fontSize: 12.5, height: 1.3)),
            ],
          ),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({required this.section});
  final NavSection section;

  @override
  Widget build(BuildContext context) {
    final active = context.select((NavProvider n) => n.active == section);
    final nav = context.read<NavProvider>();
    return Pressable(
      onTap: () => nav.scrollTo(section),
      semanticLabel: section.label,
      ringRadius: 999,
      builder: (context, s) => AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
        decoration: BoxDecoration(color: active ? AppColors.surfaceElevated : Colors.transparent, borderRadius: BorderRadius.circular(999)),
        child: Text(
          section.label,
          style: TextStyle(color: active || s.highlighted ? AppColors.textPrimary : AppColors.textSecondary, fontWeight: FontWeight.w600, fontSize: 14.5),
        ),
      ),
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
            const Padding(padding: EdgeInsets.fromLTRB(28, 8, 28, 8), child: AvailabilityLine()),
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  for (final s in NavSection.values)
                    ListTile(
                      contentPadding: const EdgeInsets.symmetric(horizontal: 28),
                      // Tighter on a short phone, so every item shows without scrolling.
                      minTileHeight: MediaQuery.sizeOf(context).height < 780 ? 44 : 56,
                      minVerticalPadding: 4,
                      title: Text(
                        s.label,
                        style: TextStyle(color: nav.active == s ? AppColors.primary : AppColors.textPrimary, fontWeight: FontWeight.w600, fontSize: 17),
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
                  PrimaryButton(label: 'Download Resume', icon: FontAwesomeIcons.fileArrowDown.data, onPressed: () => UrlUtils.openResume()),
                  const SizedBox(height: 16),
                  Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 12,
                    runSpacing: 8,
                    children: [
                      for (final s in PortfolioData.socials)
                        SocialIconButton(icon: s.icon, tooltip: s.label, size: 40, onTap: () => UrlUtils.open(s.url)),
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
