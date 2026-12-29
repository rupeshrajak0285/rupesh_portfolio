import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/utils/url_utils.dart';
import '../../data/models/contact_message.dart';
import 'visit_list.dart';

/// Contact-form messages, newest first.
class MessageList extends StatelessWidget {
  const MessageList({super.key, required this.messages});

  /// Null while loading.
  final List<ContactMessage>? messages;

  @override
  Widget build(BuildContext context) {
    final list = messages;
    if (list == null) return const LinearProgressIndicator(color: AppColors.primary);
    if (list.isEmpty) return const Text('No messages yet', style: TextStyle(color: AppColors.textMuted));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [for (final m in list) _row(m)],
    );
  }

  Widget _row(ContactMessage m) => Padding(
        padding: const EdgeInsets.only(bottom: AppSpacing.m),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(m.subject, style: const TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.w700)),
            SelectableText(
              [
                m.name,
                if (m.company.isNotEmpty) m.company,
                m.email,
                if (m.at != null) VisitList.time(m.at!),
              ].join(' · '),
              style: const TextStyle(color: AppColors.textMuted, fontSize: 12.5),
            ),
            const SizedBox(height: 4),
            SelectableText(m.message, style: const TextStyle(color: AppColors.textSecondary)),
            TextButton(
              onPressed: () => UrlUtils.email(m.email, subject: 'Re: ${m.subject}'),
              child: const Text('Reply by e-mail'),
            ),
          ],
        ),
      );
}
