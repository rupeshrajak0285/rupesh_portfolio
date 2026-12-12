import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/utils/responsive.dart';
import '../../core/utils/url_utils.dart';
import '../../data/models/models.dart';
import '../../data/portfolio_data.dart';
import '../providers/nav_provider.dart';
import 'pressable.dart';

/// "Published on" strip: one tile per store / registry the work is live on.
class PublishedStrip extends StatelessWidget {
  const PublishedStrip({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    final channels = PortfolioData.publishedWork;
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: Responsive.maxContentWidth),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: Responsive.horizontalPadding(context), vertical: AppSpacing.l),
          child: Column(
            children: [
              Text(
                '// published_on',
                style: GoogleFonts.jetBrainsMono(color: AppColors.textMuted, fontSize: 12, fontWeight: FontWeight.w600, letterSpacing: 1),
              ),
              const SizedBox(height: AppSpacing.m),
              LayoutBuilder(
                builder: (context, c) {
                  final cols = isMobile ? 2 : 4;
                  const gap = AppSpacing.m;
                  final w = (c.maxWidth - gap * (cols - 1)) / cols;
                  return Wrap(
                    spacing: gap,
                    runSpacing: gap,
                    alignment: WrapAlignment.center,
                    children: [for (final ch in channels) SizedBox(width: w, child: _ChannelTile(channel: ch))],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ChannelTile extends StatelessWidget {
  const _ChannelTile({required this.channel});
  final PublishedChannel channel;

  @override
  Widget build(BuildContext context) {
    final ch = channel;
    final nav = context.read<NavProvider>();
    final isMobile = Responsive.isMobile(context);
    return Pressable(
      semanticLabel: '${ch.label}: ${ch.detail}',
      ringRadius: 16,
      ringColor: ch.color,
      onTap: () {
        if (ch.url != null) {
          UrlUtils.open(ch.url!);
        } else if (ch.projectFilter != null) {
          nav.showProjects(ch.projectFilter!);
        }
      },
      builder: (context, s) => AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOut,
        padding: EdgeInsets.symmetric(horizontal: isMobile ? AppSpacing.m - 4 : AppSpacing.m, vertical: AppSpacing.m - 4),
        transform: Matrix4.translationValues(0, s.highlighted ? -3 : 0, 0),
        decoration: BoxDecoration(
          color: AppColors.surface.withValues(alpha: .7),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: s.highlighted ? ch.color.withValues(alpha: .6) : AppColors.border),
          boxShadow: [if (s.highlighted) BoxShadow(color: ch.color.withValues(alpha: .2), blurRadius: 24, offset: const Offset(0, 8))],
        ),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              padding: const EdgeInsets.all(7),
              decoration: BoxDecoration(
                color: AppColors.surfaceElevated,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: AppColors.border),
              ),
              child: ch.asset != null ? Image.asset(ch.asset!, fit: BoxFit.contain) : Icon(ch.icon, size: 17, color: ch.color),
            ),
            const SizedBox(width: AppSpacing.m - 4),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(ch.label, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                  Text(
                    ch.detail,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.jetBrainsMono(fontSize: 11.5, color: s.highlighted ? ch.color : AppColors.textMuted),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
