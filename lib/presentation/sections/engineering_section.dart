import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/utils/responsive.dart';
import '../../data/engineering_data.dart';
import '../../data/models/engineering.dart';
import '../../data/portfolio_data.dart';
import '../widgets/buttons.dart';
import '../widgets/dart_code.dart';
import '../widgets/pressable.dart';
import '../widgets/section_container.dart';
import '../widgets/section_header.dart';
import 'projects_section.dart';

/// Interactive "how it is built" explorer for three shipped systems.
class EngineeringSection extends StatefulWidget {
  const EngineeringSection({super.key, required this.sectionKey});
  final Key sectionKey;

  @override
  State<EngineeringSection> createState() => _EngineeringSectionState();
}

class _EngineeringSectionState extends State<EngineeringSection> {
  int _system = 0;
  int _node = 0;

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);
    final isMobile = Responsive.isMobile(context);
    final s = EngineeringData.systems[_system];
    final text = Theme.of(context).textTheme;

    final decisions = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Decisions I made', style: text.titleLarge),
        const SizedBox(height: AppSpacing.m),
        for (final (what, why) in s.decisions)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.m),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(what, style: const TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.w700, fontSize: 15)),
                const SizedBox(height: 2),
                Text(why, style: text.bodyMedium),
              ],
            ),
          ),
        OutlineButton(
          label: 'Read the case study',
          onPressed: () => openProject(context, PortfolioData.projects.firstWhere((p) => p.title == s.project)),
        ),
      ],
    );
    final code = DartCode(file: s.codeFile, code: s.code);

    return SectionContainer(
      sectionKey: widget.sectionKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SectionHeader(
            eyebrow: 'Engineering',
            title: 'How the hard parts are built',
            subtitle: 'Three systems from shipped apps. Pick one, then tap any step to see what it does.',
          ),
          const SizedBox(height: AppSpacing.xxl),
          const _Numbers(),
          const SizedBox(height: AppSpacing.xxl),
          Wrap(
            spacing: AppSpacing.s,
            runSpacing: AppSpacing.s,
            children: [
              for (var i = 0; i < EngineeringData.systems.length; i++)
                _SystemTab(
                  system: EngineeringData.systems[i],
                  selected: i == _system,
                  onTap: () => setState(() {
                    _system = i;
                    _node = 0;
                  }),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.l),
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(isMobile ? 20 : AppSpacing.xl),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(AppSpacing.radius),
              border: Border.all(color: AppColors.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(s.project, style: text.titleLarge),
                const SizedBox(height: 4),
                Text(s.summary, style: text.bodyMedium),
                const SizedBox(height: AppSpacing.l),
                _Flow(
                  system: s,
                  selected: _node,
                  horizontal: isDesktop,
                  onSelect: (i) => setState(() => _node = i),
                ),
                if (isDesktop) ...[
                  const SizedBox(height: AppSpacing.m),
                  _NodeDetail(node: s.nodes[_node], color: AppColors.primary),
                ],
                const SizedBox(height: AppSpacing.xl),
                if (isDesktop)
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: decisions),
                      const SizedBox(width: AppSpacing.xxl),
                      Expanded(child: code),
                    ],
                  )
                else ...[
                  decisions,
                  const SizedBox(height: AppSpacing.l),
                  code,
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Numbers extends StatelessWidget {
  const _Numbers();

  @override
  Widget build(BuildContext context) {
    final columns = Responsive.value(context, mobile: 2, desktop: 4);
    return LayoutBuilder(
      builder: (context, c) {
        const gap = AppSpacing.m;
        final width = ((c.maxWidth - gap * (columns - 1)) / columns).floorToDouble();
        return Wrap(
          spacing: gap,
          runSpacing: AppSpacing.l,
          children: [
            for (final (value, label) in EngineeringData.numbers)
              SizedBox(
                width: width,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(value, style: Theme.of(context).textTheme.displayMedium!.copyWith(fontSize: 40)),
                    const SizedBox(height: 4),
                    Text(label, style: Theme.of(context).textTheme.bodyMedium),
                  ],
                ),
              ),
          ],
        );
      },
    );
  }
}

class _SystemTab extends StatelessWidget {
  const _SystemTab({required this.system, required this.selected, required this.onTap});
  final SystemDesign system;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      selected: selected,
      child: Pressable(
        onTap: onTap,
        semanticLabel: system.name,
        ringRadius: 14,
        builder: (context, s) => AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          decoration: BoxDecoration(
            color: selected ? AppColors.primary.withValues(alpha: .16) : AppColors.surfaceElevated,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: selected || s.highlighted ? AppColors.primary.withValues(alpha: .7) : AppColors.border),
          ),
          child: Text(
            system.name,
            style: TextStyle(
              color: selected ? AppColors.textPrimary : AppColors.textSecondary,
              fontWeight: FontWeight.w600,
              fontSize: 14.5,
            ),
          ),
        ),
      ),
    );
  }
}

/// The steps: a connected row on desktop, a list that opens in place on phones.
class _Flow extends StatelessWidget {
  const _Flow({required this.system, required this.selected, required this.horizontal, required this.onSelect});
  final SystemDesign system;
  final int selected;
  final bool horizontal;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    final nodes = system.nodes;
    Widget node(int i) => _NodeCard(
          index: i,
          node: nodes[i],
          color: AppColors.primary,
          selected: i == selected,
          onTap: () => onSelect(i),
        );
    if (horizontal) {
      return IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (var i = 0; i < nodes.length; i++) ...[
              if (i > 0) Icon(Icons.chevron_right_rounded, size: 22, color: AppColors.primary.withValues(alpha: .8)),
              Expanded(child: node(i)),
            ],
          ],
        ),
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < nodes.length; i++) ...[
          if (i > 0) Center(child: Icon(Icons.expand_more_rounded, size: 20, color: AppColors.primary.withValues(alpha: .8))),
          node(i),
          if (i == selected) _NodeDetail(node: nodes[i], color: AppColors.primary),
        ],
      ],
    );
  }
}

class _NodeCard extends StatelessWidget {
  const _NodeCard({required this.index, required this.node, required this.color, required this.selected, required this.onTap});
  final int index;
  final SystemNode node;
  final Color color;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      selected: selected,
      child: Pressable(
        onTap: onTap,
        semanticLabel: 'Step ${index + 1}: ${node.title}',
        ringRadius: 14,
        ringColor: color,
        builder: (context, s) => AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: selected ? color.withValues(alpha: .14) : AppColors.surfaceElevated,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: selected || s.highlighted ? color.withValues(alpha: .7) : AppColors.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('${index + 1}', style: TextStyle(color: color, fontSize: 14, fontWeight: FontWeight.w700)),
              const SizedBox(height: 6),
              Text(node.title, style: const TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.w700, fontSize: 14.5, height: 1.3)),
              const SizedBox(height: 2),
              Text(node.caption, style: const TextStyle(color: AppColors.textSecondary, fontSize: 13.5, height: 1.4)),
            ],
          ),
        ),
      ),
    );
  }
}

class _NodeDetail extends StatelessWidget {
  const _NodeDetail({required this.node, required this.color});
  final SystemNode node;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      liveRegion: true,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 12, 14, 8),
        child: ConstrainedBox(
          // Two lines tall on desktop, so the page does not jump between steps.
          constraints: BoxConstraints(minHeight: Responsive.isDesktop(context) ? 52 : 0),
          child: Text(node.detail, style: Theme.of(context).textTheme.bodyLarge!.copyWith(color: AppColors.textPrimary)),
        ),
      ),
    );
  }
}
