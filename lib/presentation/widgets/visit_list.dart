import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/utils/url_utils.dart';
import '../../data/models/company_link.dart';
import '../../data/models/visit.dart';

/// The visit log, newest first; updates live while the page is open.
class VisitList extends StatefulWidget {
  const VisitList({super.key, required this.visits, this.links = const {}});

  /// Null while loading.
  final List<Visit>? visits;

  /// By code, to name the company or person a visit came from.
  final Map<String, CompanyLink> links;

  static const int preview = 10;

  /// `25 Dec, 4:05 PM` in the viewer's time zone.
  static String time(DateTime t) {
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    final l = t.toLocal();
    final h = l.hour % 12 == 0 ? 12 : l.hour % 12;
    return '${l.day} ${months[l.month - 1]}, $h:${l.minute.toString().padLeft(2, '0')} ${l.hour < 12 ? 'AM' : 'PM'}';
  }

  @override
  State<VisitList> createState() => _VisitListState();
}

class _VisitListState extends State<VisitList> {
  bool _all = false;

  @override
  Widget build(BuildContext context) {
    final visits = widget.visits;
    if (visits == null) return const LinearProgressIndicator(color: AppColors.primary);
    if (visits.isEmpty) return const Text('No visits yet', style: TextStyle(color: AppColors.textMuted));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final v in _all ? visits : visits.take(VisitList.preview)) _row(v),
        if (visits.length > VisitList.preview)
          TextButton(
            onPressed: () => setState(() => _all = !_all),
            child: Text(_all ? 'Show less' : 'Show all ${visits.length}'),
          ),
      ],
    );
  }

  Widget _row(Visit v) {
    final link = widget.links[v.link];
    final who = v.name.isNotEmpty ? v.name : link?.name ?? v.link;
    final linkedin = v.linkedin ?? (v.name.isEmpty ? link?.linkedin : null);
    final what = switch (v.event) {
      'resume' => 'opened the resume',
      'intro' => 'left their name',
      _ => 'visited the portfolio',
    };
    final details = [
      if (v.at != null) VisitList.time(v.at!),
      if (v.device.isNotEmpty) v.device,
      if (v.zone.isNotEmpty) v.zone,
      'from ${v.source == '(direct)' ? 'a direct link' : v.source.replaceAll('_', '.')}',
      if (v.returning) 'returning',
    ].join(' · ');
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.s),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 2, right: AppSpacing.s),
            child: Icon(
                switch (v.event) {
                  'resume' => Icons.description_rounded,
                  'intro' => Icons.person_rounded,
                  _ => Icons.visibility_rounded,
                },
                size: 16,
                color: who != null ? AppColors.success : AppColors.primary),
          ),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('${who ?? 'Someone'} $what',
                  style: TextStyle(
                      color: AppColors.textPrimary, fontWeight: who != null ? FontWeight.w700 : FontWeight.w400)),
              Text(details, style: const TextStyle(color: AppColors.textMuted, fontSize: 12.5)),
              if (linkedin != null)
                TextButton(
                  onPressed: () => UrlUtils.open(linkedin),
                  child: Text(linkedin.replaceFirst('https://www.', '')),
                ),
            ]),
          ),
        ],
      ),
    );
  }
}
