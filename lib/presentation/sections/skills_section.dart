import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/utils/responsive.dart';
import '../../data/models/models.dart';
import '../../data/portfolio_data.dart';
import '../widgets/equal_grid.dart';
import '../widgets/hover_card.dart';
import '../widgets/section_container.dart';
import '../widgets/section_header.dart';
import '../widgets/tag_chip.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key, required this.sectionKey});
  final Key sectionKey;

  @override
  Widget build(BuildContext context) {
    return SectionContainer(
      sectionKey: sectionKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SectionHeader(
            eyebrow: 'Skills',
            title: 'Tools I use to build and ship',
            subtitle: 'From Flutter and native code to ASP.NET Web APIs, and out to the stores.',
          ),
          const SizedBox(height: 40),
          EqualGrid(
            columns: Responsive.value(context, mobile: 1, tablet: 2, desktop: 3),
            children: [for (final g in PortfolioData.skillGroups) _SkillCard(group: g)],
          ),
        ],
      ),
    );
  }
}

class _SkillCard extends StatelessWidget {
  const _SkillCard({required this.group});
  final SkillGroup group;

  @override
  Widget build(BuildContext context) {
    return HoverCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(group.icon, size: 19, color: AppColors.primary),
              const SizedBox(width: 12),
              Expanded(child: Text(group.title, style: Theme.of(context).textTheme.titleLarge!.copyWith(fontSize: 18))),
            ],
          ),
          const SizedBox(height: 18),
          Wrap(spacing: 8, runSpacing: 8, children: [for (final s in group.skills) TagChip(s, small: true)]),
        ],
      ),
    );
  }
}
