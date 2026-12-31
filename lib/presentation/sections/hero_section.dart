import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_colors.dart';
import '../../core/utils/responsive.dart';
import '../../core/utils/url_utils.dart';
import '../../data/portfolio_data.dart';
import '../providers/nav_provider.dart';
import '../widgets/buttons.dart';
import '../widgets/section_container.dart';
import '../widgets/section_header.dart';
import '../widgets/tag_chip.dart';

/// First screen: who, what and for whom on the left, portrait on the right.
class HeroSection extends StatelessWidget {
  const HeroSection({super.key, required this.sectionKey});
  final Key sectionKey;

  /// Shortest first screen the layout is squeezed into; below it the page scrolls.
  static const double _minFitHeight = 600;

  /// Width over height of the portrait photo.
  static const double _portraitRatio = 900 / 1011;

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    if (Responsive.isMobile(context)) {
      return SectionContainer(
        sectionKey: sectionKey,
        topPadding: 92,
        verticalPadding: 32,
        // On a phone the portrait comes first, but leaves room for the headline.
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(maxHeight: (height * .44).clamp(250.0, 460.0)),
                child: const _Portrait(),
              ),
            ),
            const SizedBox(height: 26),
            const _HeroCopy(),
          ],
        ),
      );
    }

    // Everything from the badge to the core stack fits in the window, however
    // short it is: a laptop browser leaves far less height than a monitor.
    final roomy = height >= 860;
    final top = roomy ? Responsive.value<double>(context, mobile: 92, tablet: 124, desktop: 124, wide: 140) : 98.0;
    final bottom = roomy ? 48.0 : 24.0;
    final available = (height < _minFitHeight ? _minFitHeight : height) - top - bottom;
    final gap = Responsive.isTablet(context) ? 40.0 : 64.0;
    return SectionContainer(
      sectionKey: sectionKey,
      topPadding: top,
      verticalPadding: bottom,
      child: LayoutBuilder(
        builder: (context, c) {
          final portraitWidth = math.min((c.maxWidth - gap) * .43, available * _portraitRatio);
          final copyWidth = c.maxWidth - gap - portraitWidth;
          return Row(
            children: [
              SizedBox(
                width: copyWidth,
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxHeight: available),
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: SizedBox(width: copyWidth, child: const _HeroCopy()),
                  ),
                ),
              ),
              SizedBox(width: gap),
              SizedBox(width: portraitWidth, child: const _Portrait()),
            ],
          );
        },
      ),
    );
  }
}

class _HeroCopy extends StatelessWidget {
  const _HeroCopy();

  static const _factIcons = [Icons.schedule_rounded, Icons.rocket_launch_outlined, Icons.hub_outlined];

  @override
  Widget build(BuildContext context) {
    final nav = context.read<NavProvider>();
    final text = Theme.of(context).textTheme;
    final height = MediaQuery.sizeOf(context).height;
    final isMobile = Responsive.isMobile(context);
    // Gaps tighten on a short window.
    final k = isMobile ? 1.0 : (height / 900).clamp(.66, 1.0);
    return LayoutBuilder(
      builder: (context, c) {
        // Sized from the column and the window height, so it fits a laptop and a monitor alike.
        final byWidth = c.maxWidth * .088;
        final size = (isMobile ? byWidth : math.min(byWidth, height * .08)).clamp(35.0, 108.0);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Eyebrow('Open to Flutter and .NET roles, Pune or remote', boxed: true),
            SizedBox(height: 26 * k),
            Semantics(
              header: true,
              child: Text.rich(
                const TextSpan(
                  text: PortfolioData.heroLead,
                  children: [
                    TextSpan(
                      text: PortfolioData.heroAccent,
                      style: TextStyle(color: AppColors.primary),
                    ),
                  ],
                ),
                textScaler: TextScaler.noScaling,
                style: text.displayLarge!.copyWith(fontSize: size, height: 1.06, letterSpacing: size * -.028),
              ),
            ),
            SizedBox(height: 24 * k),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 860),
              child: Text(PortfolioData.heroPitch, style: text.bodyLarge!.copyWith(fontSize: k < .9 ? 16.5 : 18)),
            ),
            SizedBox(height: 24 * k),
            Wrap(
              spacing: 22,
              runSpacing: 10,
              children: [
                for (final (i, f) in PortfolioData.heroFacts.indexed)
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(_factIcons[i], size: 18, color: AppColors.primary),
                      const SizedBox(width: 9),
                      Flexible(
                        child: Text(
                          f,
                          style: const TextStyle(color: AppColors.textPrimary, fontSize: 15.5, fontWeight: FontWeight.w600),
                        ),
                      ),
                    ],
                  ),
              ],
            ),
            SizedBox(height: 32 * k),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                PrimaryButton(label: 'See my work', onPressed: () => nav.scrollTo(NavSection.projects)),
                OutlineButton(label: 'Resume', icon: FontAwesomeIcons.fileArrowDown.data, onPressed: UrlUtils.openResume),
                for (final s in PortfolioData.socials) SocialIconButton(icon: s.icon, tooltip: s.label, size: 48, onTap: () => UrlUtils.open(s.url)),
              ],
            ),
            SizedBox(height: 36 * k),
            const Divider(height: 1, color: AppColors.border),
            SizedBox(height: 20 * k),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                const Padding(
                  padding: EdgeInsets.only(right: 8),
                  child: Text(
                    'Core stack',
                    style: TextStyle(color: AppColors.textMuted, fontSize: 14, fontWeight: FontWeight.w600),
                  ),
                ),
                for (final t in PortfolioData.coreStack) TagChip(t, small: true),
              ],
            ),
          ],
        );
      },
    );
  }
}

/// The whole portrait, uncropped, with name and availability on the card.
class _Portrait extends StatelessWidget {
  const _Portrait();

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    final inset = isMobile ? 14.0 : 20.0;
    return Padding(
      padding: EdgeInsets.all(isMobile ? 6 : 14),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 900),
        child: AspectRatio(
          aspectRatio: HeroSection._portraitRatio,
          child: LayoutBuilder(builder: (context, box) => Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned.fill(
                child: Transform.rotate(
                  angle: .035,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: .1),
                      borderRadius: BorderRadius.circular(32),
                      border: Border.all(color: AppColors.primary.withValues(alpha: .55)),
                    ),
                  ),
                ),
              ),
              Positioned.fill(
                child: Container(
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(32),
                    border: Border.all(color: AppColors.borderStrong),
                  ),
                  child: Image.asset(
                    'assets/images/profile.jpg',
                    fit: BoxFit.cover,
                    // Medium uses mipmaps, which keeps the 1800 px photo crisp when shown smaller.
                    filterQuality: FilterQuality.medium,
                    semanticLabel: 'Portrait of ${PortfolioData.name}',
                  ),
                ),
              ),
              Positioned(
                left: inset,
                right: inset,
                bottom: inset,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: isMobile ? 16 : 22, vertical: isMobile ? 10 : 13),
                  decoration: BoxDecoration(
                    color: const Color(0xEB111114),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: AppColors.borderStrong),
                  ),
                  child: Wrap(
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 20,
                    runSpacing: 6,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(PortfolioData.name, style: Theme.of(context).textTheme.titleLarge!.copyWith(fontSize: isMobile ? 18 : 20, height: 1.3)),
                          const Text(PortfolioData.location, style: TextStyle(color: AppColors.textSecondary, fontSize: 14.5)),
                        ],
                      ),
                      // A small portrait has no room for a second row.
                      if (box.maxWidth >= 310) const AvailabilityLine(label: 'Ready to join'),
                    ],
                  ),
                ),
              ),
            ],
          )),
        ),
      ),
    );
  }
}

/// Green dot and the current availability.
class AvailabilityLine extends StatelessWidget {
  const AvailabilityLine({super.key, this.label = PortfolioData.availability});
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: const BoxDecoration(color: AppColors.success, shape: BoxShape.circle),
        ),
        const SizedBox(width: 9),
        Flexible(
          child: Text(
            label,
            style: const TextStyle(color: AppColors.success, fontWeight: FontWeight.w600, fontSize: 14),
          ),
        ),
      ],
    );
  }
}
