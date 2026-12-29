import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_colors.dart';
import '../../core/utils/responsive.dart';
import '../../core/utils/url_utils.dart';
import '../../data/models/models.dart';
import '../../data/portfolio_data.dart';
import '../providers/nav_provider.dart';
import 'equal_grid.dart';
import 'hover_card.dart';

/// One tile per store or registry the work is live on.
class PublishedStrip extends StatelessWidget {
  const PublishedStrip({super.key});

  @override
  Widget build(BuildContext context) => EqualGrid(
        columns: Responsive.isDesktop(context) ? 4 : 2,
        gap: Responsive.isMobile(context) ? 10 : 16,
        children: [for (final ch in PortfolioData.publishedWork) _ChannelTile(channel: ch)],
      );
}

class _ChannelTile extends StatelessWidget {
  const _ChannelTile({required this.channel});
  final PublishedChannel channel;

  @override
  Widget build(BuildContext context) {
    final ch = channel;
    final nav = context.read<NavProvider>();
    final isMobile = Responsive.isMobile(context);
    final mark = SizedBox.square(
      dimension: 26,
      child: ch.asset != null
          ? Image.asset(ch.asset!, fit: BoxFit.contain, filterQuality: FilterQuality.medium)
          : Icon(ch.icon, size: 23, color: AppColors.textPrimary),
    );
    final label = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(ch.label, style: const TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.w600, fontSize: 15.5)),
        const SizedBox(height: 2),
        Text(ch.detail, style: const TextStyle(color: AppColors.textSecondary, fontSize: 14)),
      ],
    );
    return HoverCard(
      semanticLabel: '${ch.label}: ${ch.detail}',
      padding: EdgeInsets.all(isMobile ? 14 : 18),
      borderRadius: 16,
      onTap: () {
        if (ch.url != null) {
          UrlUtils.open(ch.url!);
        } else if (ch.projectFilter != null) {
          nav.showProjects(ch.projectFilter!);
        }
      },
      child: isMobile
          ? Column(crossAxisAlignment: CrossAxisAlignment.start, children: [mark, const SizedBox(height: 10), label])
          : Row(children: [mark, const SizedBox(width: 16), Expanded(child: label)]),
    );
  }
}
