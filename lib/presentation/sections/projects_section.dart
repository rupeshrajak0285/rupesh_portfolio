import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_colors.dart';
import '../../core/utils/responsive.dart';
import '../../data/models/models.dart';
import '../../data/portfolio_data.dart';
import '../providers/nav_provider.dart';
import '../widgets/buttons.dart';
import '../widgets/equal_grid.dart';
import '../widgets/pressable.dart';
import '../widgets/project/project_card.dart';
import '../widgets/project/project_showcase.dart';
import '../widgets/section_container.dart';
import '../widgets/section_header.dart';

export '../widgets/project/project_dialog.dart' show ProjectDetailDialog, openProject;

/// Main projects in a large panel, then every project in a filterable grid.
class ProjectsSection extends StatefulWidget {
  const ProjectsSection({super.key, required this.sectionKey});
  final Key sectionKey;

  @override
  State<ProjectsSection> createState() => _ProjectsSectionState();
}

class _ProjectsSectionState extends State<ProjectsSection> {
  static const _filters = ['All', 'On Stores', 'ASP.NET', 'Odoo', 'Odoo Store', 'Demo Video', 'Firebase', 'Web', 'Open Source'];
  final _gridKey = GlobalKey();
  String _filter = 'All';
  bool _expanded = false;
  ValueNotifier<String>? _external;

  @override
  void initState() {
    super.initState();
    _external = context.read<NavProvider>().projectFilter;
    _filter = _external!.value;
    _external!.addListener(_onExternalFilter);
  }

  void _onExternalFilter() {
    final f = _external!.value;
    if (f != _filter && _filters.contains(f) && mounted) setState(() => _filter = f);
  }

  @override
  void dispose() {
    _external?.removeListener(_onExternalFilter);
    super.dispose();
  }

  void _select(String f) {
    setState(() => _filter = f);
    _external?.value = f;
  }

  static List<Project> _matching(String f) =>
      f == 'All' ? PortfolioData.projects : PortfolioData.projects.where((p) => p.tags.contains(f)).toList();

  @override
  Widget build(BuildContext context) {
    final columns = Responsive.value(context, mobile: 1, tablet: 2, desktop: 3, wide: 4);
    final total = PortfolioData.projects.length;
    final matching = _matching(_filter);
    final preview = columns == 1 ? 5 : columns * (columns == 4 ? 2 : 3);
    final folded = _filter == 'All' && !_expanded && matching.length > preview;

    return SectionContainer(
      sectionKey: widget.sectionKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SectionHeader(
            eyebrow: 'Work',
            title: '$total projects, and what I did on each',
            subtitle:
                'Apps on Google Play, the App Store and the Odoo Apps Store, plus open-source packages. Pick one to see its screens, my part in it and its main functions.',
          ),
          const SizedBox(height: 40),
          const ProjectShowcase(),
          const SizedBox(height: 56),
          Text('All projects', key: _gridKey, style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 18),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              for (final f in _filters)
                _FilterChip(label: f, count: _matching(f).length, selected: _filter == f, onTap: () => _select(f)),
            ],
          ),
          const SizedBox(height: 28),
          EqualGrid(
            key: ValueKey(_filter),
            columns: columns,
            gap: 20,
            children: [for (final p in folded ? matching.take(preview) : matching) ProjectCard(project: p)],
          ),
          if (_filter == 'All' && matching.length > preview) ...[
            const SizedBox(height: 32),
            Center(
              child: OutlineButton(
                label: folded ? 'Show all $total projects' : 'Show fewer projects',
                icon: folded ? Icons.expand_more_rounded : Icons.expand_less_rounded,
                onPressed: () {
                  setState(() => _expanded = folded);
                  final grid = _gridKey.currentContext;
                  if (!folded && grid != null) Scrollable.ensureVisible(grid, alignment: .15);
                },
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({required this.label, required this.count, required this.selected, required this.onTap});
  final String label;
  final int count;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      selected: selected,
      child: Pressable(
        onTap: onTap,
        semanticLabel: '$label ($count)',
        ringRadius: 999,
        builder: (context, s) => AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
          decoration: BoxDecoration(
            color: selected ? AppColors.primary : AppColors.surface,
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: selected ? AppColors.primary : (s.highlighted ? AppColors.textMuted : AppColors.borderStrong)),
          ),
          child: Text.rich(
            TextSpan(
              text: label,
              children: [
                TextSpan(text: '  $count', style: TextStyle(color: selected ? AppColors.onPrimary : AppColors.textMuted, fontWeight: FontWeight.w500)),
              ],
            ),
            style: TextStyle(color: selected ? AppColors.onPrimary : AppColors.textPrimary, fontWeight: FontWeight.w600, fontSize: 14),
          ),
        ),
      ),
    );
  }
}
