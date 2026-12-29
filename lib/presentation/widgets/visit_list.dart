import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../data/models/visit.dart';

/// The visit log, newest first; updates live while the page is open.
class VisitList extends StatefulWidget {
  const VisitList({super.key, required this.visits, this.companyNames = const {}});

  /// Null while loading.
  final List<Visit>? visits;

  /// Link code → company name.
  final Map<String, String> companyNames;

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
    final company = v.link == null ? null : widget.companyNames[v.link] ?? v.link;
    final what = v.event == 'resume' ? 'opened the resume' : 'visited the portfolio';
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
            child: Icon(v.event == 'resume' ? Icons.description_rounded : Icons.visibility_rounded,
                size: 16, color: company != null ? AppColors.success : AppColors.primary),
          ),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('${company ?? 'Someone'} $what',
                  style: TextStyle(
                      color: AppColors.textPrimary, fontWeight: company != null ? FontWeight.w700 : FontWeight.w400)),
              Text(details, style: const TextStyle(color: AppColors.textMuted, fontSize: 12.5)),
            ]),
          ),
        ],
      ),
    );
  }
}
