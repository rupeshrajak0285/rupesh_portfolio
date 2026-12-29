import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/utils/responsive.dart';
import '../../../data/models/models.dart';
import '../../../data/portfolio_data.dart';
import '../buttons.dart';
import '../device_frame.dart';
import '../pressable.dart';
import 'project_dialog.dart';
import 'project_parts.dart';

/// Large panel for the main projects: pick an app, then step through its screens.
class ProjectShowcase extends StatefulWidget {
  const ProjectShowcase({super.key});

  @override
  State<ProjectShowcase> createState() => _ProjectShowcaseState();
}

class _ProjectShowcaseState extends State<ProjectShowcase> {
  static final List<Project> _projects = [
    for (final title in PortfolioData.showcase) PortfolioData.projects.firstWhere((p) => p.title == title),
  ];

  int _project = 0;
  int _screen = 0;

  @override
  Widget build(BuildContext context) {
    final p = _projects[_project];
    final isDesktop = Responsive.isDesktop(context);
    final stage = DecoratedBox(
      decoration: projectBackdrop(p.accent),
      child: _Stage(project: p, index: _screen, onChanged: (i) => setState(() => _screen = i)),
    );
    final copy = _Copy(project: p);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _tabs(context),
        const SizedBox(height: 16),
        Container(
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: AppColors.border),
          ),
          child: isDesktop
              // The copy sets the height and the stage fills it.
              ? Stack(
                  children: [
                    Positioned.fill(
                      child: Row(
                        children: [const Spacer(flex: 11), Expanded(flex: 10, child: SizedBox.expand(child: stage))],
                      ),
                    ),
                    Row(
                      children: [
                        Expanded(
                          flex: 11,
                          child: ConstrainedBox(constraints: const BoxConstraints(minHeight: 660), child: Center(child: copy)),
                        ),
                        const Spacer(flex: 10),
                      ],
                    ),
                  ],
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(height: Responsive.isMobile(context) ? 480 : 600, child: stage),
                    copy,
                  ],
                ),
        ),
      ],
    );
  }

  Widget _tabs(BuildContext context) {
    Widget tab(int i) => _Tab(
          project: _projects[i],
          selected: i == _project,
          onTap: () => setState(() {
            _project = i;
            _screen = 0;
          }),
        );
    if (Responsive.isDesktop(context)) {
      return IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (var i = 0; i < _projects.length; i++) ...[
              if (i > 0) const SizedBox(width: 12),
              Expanded(child: tab(i)),
            ],
          ],
        ),
      );
    }
    return ScrollConfiguration(
      behavior: ScrollConfiguration.of(context)
          .copyWith(dragDevices: {PointerDeviceKind.touch, PointerDeviceKind.mouse, PointerDeviceKind.trackpad}),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            for (var i = 0; i < _projects.length; i++) ...[
              if (i > 0) const SizedBox(width: 10),
              SizedBox(width: 210, child: tab(i)),
            ],
          ],
        ),
      ),
    );
  }
}

class _Tab extends StatelessWidget {
  const _Tab({required this.project, required this.selected, required this.onTap});
  final Project project;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      selected: selected,
      child: Pressable(
        onTap: onTap,
        semanticLabel: 'Show ${project.title}',
        builder: (context, s) => AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: selected ? AppColors.surfaceElevated : AppColors.surface,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: selected ? AppColors.primary : (s.highlighted ? AppColors.borderStrong : AppColors.border)),
          ),
          child: Row(
            children: [
              ProjectIcon(project: project, size: 34),
              const SizedBox(width: 11),
              Expanded(
                child: Text(
                  project.title.split(' · ').first,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: selected ? AppColors.textPrimary : AppColors.textSecondary,
                    fontSize: 14,
                    height: 1.3,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Copy extends StatelessWidget {
  const _Copy({required this.project});
  final Project project;

  @override
  Widget build(BuildContext context) {
    final p = project;
    final text = Theme.of(context).textTheme;
    final isMobile = Responsive.isMobile(context);
    final did = CheckList(title: 'What I did', items: p.responsibilities.take(4));
    final functions = CheckList(title: 'Main functions', items: p.features.take(4));
    return Padding(
      padding: EdgeInsets.all(isMobile ? 22 : 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text([p.category, if (p.role != null) p.role!].join('  |  '), style: const TextStyle(color: AppColors.textMuted, fontSize: 14)),
          const SizedBox(height: 10),
          Text(p.title, style: text.headlineMedium!.copyWith(fontSize: isMobile ? 27 : 36, height: 1.15, fontWeight: FontWeight.w700)),
          const SizedBox(height: 12),
          Text(p.tagline, style: text.bodyLarge),
          if (p.metrics.isNotEmpty) ...[const SizedBox(height: 24), ProjectMetrics(project: p)],
          const SizedBox(height: 26),
          if (isMobile) ...[
            did,
            const SizedBox(height: 14),
            functions,
          ] else
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [Expanded(child: did), const SizedBox(width: 32), Expanded(child: functions)],
            ),
          const SizedBox(height: 18),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              PrimaryButton(label: 'Read the case study', onPressed: () => openProject(context, p)),
              for (final l in ProjectLink.of(p)) ProjectLinkButton(l),
            ],
          ),
        ],
      ),
    );
  }
}

/// The selected screen in front, its neighbours behind; both are tappable.
class _Stage extends StatelessWidget {
  const _Stage({required this.project, required this.index, required this.onChanged});
  final Project project;
  final int index;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final shots = project.screenshots;
    final n = shots.length;
    return LayoutBuilder(
      builder: (context, c) {
        final byHeight = DeviceFrame.widthFor(c.maxHeight - 112);
        final main = byHeight.clamp(120.0, c.maxWidth * .62).clamp(120.0, 400.0);
        final side = main * .8;
        Widget phone(int i, double width, String label) => Pressable(
              onTap: () => onChanged(i),
              semanticLabel: label,
              ringRadius: width * .14,
              builder: (_, __) => DeviceFrame(image: shots[i], width: width),
            );
        return Stack(
          clipBehavior: Clip.hardEdge,
          alignment: Alignment.center,
          children: [
            if (n > 2)
              Positioned(
                left: c.maxWidth / 2 - main * .5 - side * .78,
                top: (c.maxHeight - 56 - DeviceFrame.heightFor(side)) / 2,
                child: phone((index - 1 + n) % n, side, 'Previous screen'),
              ),
            if (n > 1)
              Positioned(
                left: c.maxWidth / 2 + main * .5 - side * .22,
                top: (c.maxHeight - 56 - DeviceFrame.heightFor(side)) / 2,
                child: phone((index + 1) % n, side, 'Next screen'),
              ),
            Positioned(
              top: (c.maxHeight - 56 - DeviceFrame.heightFor(main)) / 2,
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 220),
                child: DeviceFrame(key: ValueKey(shots[index]), image: shots[index], width: main),
              ),
            ),
            if (n > 1)
              Positioned(
                bottom: 16,
                child: Row(
                  children: [
                    _Arrow(icon: Icons.arrow_back_rounded, label: 'Previous screen', onTap: () => onChanged((index - 1 + n) % n)),
                    SizedBox(
                      width: 76,
                      child: Text('${index + 1} of $n',
                          textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600)),
                    ),
                    _Arrow(icon: Icons.arrow_forward_rounded, label: 'Next screen', onTap: () => onChanged((index + 1) % n)),
                  ],
                ),
              ),
          ],
        );
      },
    );
  }
}

class _Arrow extends StatelessWidget {
  const _Arrow({required this.icon, required this.label, required this.onTap});
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: onTap,
      semanticLabel: label,
      ringRadius: 999,
      builder: (context, s) => Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: s.highlighted ? AppColors.primary : AppColors.background,
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.borderStrong),
        ),
        child: Icon(icon, size: 19, color: s.highlighted ? AppColors.onPrimary : AppColors.textPrimary),
      ),
    );
  }
}
