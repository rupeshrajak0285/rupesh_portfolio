import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/utils/linkedin_url.dart';
import '../../core/utils/url_utils.dart';
import '../../data/models/company_link.dart';
import '../../services/company_links.dart';

/// Creates one link per company or person and shows how often each one was opened.
class CompanyLinksPanel extends StatefulWidget {
  const CompanyLinksPanel({super.key, required this.links, required this.onAdd, required this.onRemove});

  /// Null while loading.
  final List<CompanyLink>? links;
  final Future<void> Function(CompanyLink link) onAdd;
  final Future<void> Function(String code) onRemove;

  @override
  State<CompanyLinksPanel> createState() => _CompanyLinksPanelState();
}

class _CompanyLinksPanelState extends State<CompanyLinksPanel> {
  final _input = TextEditingController();
  final _linkedin = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _input.dispose();
    _linkedin.dispose();
    super.dispose();
  }

  Future<void> _run(Future<void> Function() action) async {
    try {
      await action();
      if (mounted) setState(() => _error = null);
    } catch (e) {
      if (mounted) setState(() => _error = 'Could not save: $e');
    }
  }

  void _add() {
    final name = _input.text.trim();
    if (name.isEmpty) return;
    final invalid = LinkedInUrl.validate(_linkedin.text);
    if (invalid != null) {
      setState(() => _error = invalid);
      return;
    }
    _run(() async {
      await widget.onAdd(CompanyLinks.create(name, linkedin: LinkedInUrl.normalize(_linkedin.text)));
      _input.clear();
      _linkedin.clear();
    });
  }

  Future<void> _remove(CompanyLink link) async {
    final yes = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text('Remove ${link.name}?'),
        content: const Text('Its counts are deleted and cannot be restored. The link still opens the resume.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Cancel')),
          TextButton(onPressed: () => Navigator.pop(c, true), child: const Text('Remove')),
        ],
      ),
    );
    if (yes == true) await _run(() => widget.onRemove(link.code));
  }

  Future<void> _copy(String what, String url) async {
    await Clipboard.setData(ClipboardData(text: url));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$what link copied')));
  }

  @override
  Widget build(BuildContext context) {
    final links = widget.links;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Make one link per company or person and send each only their own. When it is opened, Recent visits shows that name.',
          style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
        ),
        const SizedBox(height: AppSpacing.m),
        Row(children: [
          Expanded(
            child: TextField(
              controller: _input,
              maxLength: 80,
              onSubmitted: (_) => _add(),
              style: const TextStyle(color: AppColors.textPrimary),
              decoration: const InputDecoration(hintText: 'Company or person', counterText: ''),
            ),
          ),
          const SizedBox(width: AppSpacing.s),
          FilledButton(onPressed: _add, child: const Text('Add')),
        ]),
        const SizedBox(height: AppSpacing.s),
        TextField(
          controller: _linkedin,
          maxLength: 300,
          onSubmitted: (_) => _add(),
          style: const TextStyle(color: AppColors.textPrimary),
          decoration: const InputDecoration(hintText: 'Their LinkedIn link (optional)', counterText: ''),
        ),
        if (_error != null)
          Padding(
            padding: const EdgeInsets.only(top: AppSpacing.s),
            child: Text(_error!, style: const TextStyle(color: AppColors.pink, fontSize: 13)),
          ),
        const SizedBox(height: AppSpacing.m),
        if (links == null)
          const LinearProgressIndicator(color: AppColors.primary)
        else if (links.isEmpty)
          const Text('No links yet', style: TextStyle(color: AppColors.textMuted)),
        for (final l in links ?? const <CompanyLink>[]) _row(l),
      ],
    );
  }

  Widget _row(CompanyLink l) {
    final status = l.isUnopened
        ? 'Not opened yet'
        : 'Resume ${l.resumeOpens} · Portfolio ${l.portfolioViews} · last opened ${l.lastDay ?? '-'}';
    final days = l.days.entries.toList()..sort((a, b) => b.key.compareTo(a.key));
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.s),
      decoration: const BoxDecoration(border: Border(top: BorderSide(color: AppColors.border))),
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(l.name, style: const TextStyle(fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
            Tooltip(
              message: days.isEmpty ? l.code : days.take(14).map((e) => '${e.key}: ${e.value}').join('\n'),
              child: Text(status, style: TextStyle(fontSize: 13, color: l.isUnopened ? AppColors.textMuted : AppColors.success)),
            ),
          ]),
          Wrap(children: [
            if (l.linkedin != null)
              TextButton(onPressed: () => UrlUtils.open(l.linkedin!), child: const Text('LinkedIn')),
            TextButton(onPressed: () => _copy('Resume', CompanyLinks.resumeUrl(l.code)), child: const Text('Copy resume link')),
            TextButton(
                onPressed: () => _copy('Portfolio', CompanyLinks.portfolioUrl(l.code)), child: const Text('Copy portfolio link')),
            TextButton(onPressed: () => _remove(l), child: const Text('Remove')),
          ]),
        ],
      ),
    );
  }
}
