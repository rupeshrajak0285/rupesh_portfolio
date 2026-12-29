import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/utils/responsive.dart';
import '../../data/portfolio_data.dart';
import '../widgets/animated_counter.dart';
import '../widgets/equal_grid.dart';
import '../widgets/hover_card.dart';
import '../widgets/published_strip.dart';
import '../widgets/section_container.dart';

/// Right under the hero: areas of work, numbers and where the apps are live.
class OverviewSection extends StatelessWidget {
  const OverviewSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    final text = Theme.of(context).textTheme;
    final stats = [
      for (final s in PortfolioData.stats) AnimatedCounter(value: s.value, suffix: s.suffix, label: s.label),
    ];
    return SectionContainer(
      topPadding: 16,
      verticalPadding: isMobile ? 24 : 40,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          EqualGrid(
            columns: Responsive.value(context, mobile: 2, tablet: 3, desktop: 6),
            gap: isMobile ? 10 : 16,
            children: [
              for (final (icon, area, title, detail) in PortfolioData.capabilities)
                HoverCard(
                  padding: EdgeInsets.all(isMobile ? 16 : 22),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(icon, size: 24, color: AppColors.primary),
                      const SizedBox(height: 16),
                      Text(area, style: const TextStyle(color: AppColors.textMuted, fontSize: 13.5)),
                      const SizedBox(height: 3),
                      Text(title, style: text.titleLarge!.copyWith(fontSize: isMobile ? 16 : 18, height: 1.3)),
                      if (!isMobile) ...[
                        const SizedBox(height: 8),
                        Text(detail, style: text.bodyMedium!.copyWith(fontSize: 14.5, height: 1.5)),
                      ],
                    ],
                  ),
                ),
            ],
          ),
          const SizedBox(height: 40),
          if (Responsive.isDesktop(context))
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final (i, s) in stats.indexed) ...[
                    if (i > 0) const Padding(padding: EdgeInsets.only(right: 32), child: VerticalDivider(width: 1, color: AppColors.borderStrong)),
                    Expanded(child: s),
                  ],
                ],
              ),
            )
          else
            EqualGrid(columns: isMobile ? 2 : 5, gap: 24, children: stats),
          const SizedBox(height: 40),
          const PublishedStrip(),
        ],
      ),
    );
  }
}
