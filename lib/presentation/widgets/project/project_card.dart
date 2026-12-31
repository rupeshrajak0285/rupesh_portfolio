import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../data/models/models.dart';
import '../hover_card.dart';
import '../tag_chip.dart';
import 'project_dialog.dart';
import 'project_parts.dart';

/// Grid card: screens, what the app is, what I did and its main functions.
class ProjectCard extends StatelessWidget {
  const ProjectCard({super.key, required this.project});
  final Project project;

  static final Set<String> _precached = {};

  /// Warms the image cache for the dialog gallery while the pointer hovers.
  void _precache(BuildContext context) {
    if (!_precached.add(project.title)) return;
    for (final s in project.screenshots) {
      precacheImage(AssetImage(s), context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = project;
    final text = Theme.of(context).textTheme;
    return HoverCard(
      padding: EdgeInsets.zero,
      semanticLabel: '${p.title}: ${p.tagline}',
      onHoverChanged: (h) {
        if (h) _precache(context);
      },
      onTap: () => openProject(context, p),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(19)),
            child: AspectRatio(aspectRatio: 16 / 10.5, child: ProjectVisual(project: p)),
          ),
          // Fills the row, so the links line up along the bottom of each row.
          Flexible(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 22, 24, 22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          ProjectIcon(project: p),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(p.title, style: text.titleLarge!.copyWith(fontSize: 19, height: 1.25)),
                                const SizedBox(height: 2),
                                Text(p.category, style: const TextStyle(color: AppColors.textMuted, fontSize: 13)),
                              ],
                            ),
                          ),
                          for (final pl in p.platforms)
                            Padding(
                              padding: const EdgeInsets.only(left: 9),
                              child: Icon(platformIcon(pl), size: 15, color: AppColors.textSecondary),
                            ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      Text(p.tagline, style: text.bodyMedium!.copyWith(color: AppColors.textPrimary)),
                      if (p.inProgress) ...[
                        const SizedBox(height: 10),
                        const TagChip('In progress', color: AppColors.warning, small: true),
                      ],
                      const SizedBox(height: 18),
                      CheckList(
                        title: p.role == null ? 'What I did' : 'What I did as ${_lowerFirst(p.role!)}',
                        items: p.responsibilities.take(2),
                        fontSize: 14,
                      ),
                      const SizedBox(height: 8),
                      CheckList(title: 'Main functions', items: p.features.take(3), fontSize: 14),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: [for (final t in p.tech.where((t) => t != 'Flutter').take(4)) TagChip(t, small: true)],
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 22),
                    child: Row(
                      children: [
                        const Expanded(
                          child: Text('Case study', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w700, fontSize: 14.5)),
                        ),
                        for (final l in ProjectLink.of(p))
                          Padding(padding: const EdgeInsets.only(left: 8), child: ProjectLinkButton(l, iconOnly: true)),
                        const SizedBox(height: 38),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// "Sole Flutter developer" becomes "sole Flutter developer" mid-sentence.
  static String _lowerFirst(String s) => s.startsWith('Flutter') || s.startsWith('ASP') ? s : s[0].toLowerCase() + s.substring(1);
}
