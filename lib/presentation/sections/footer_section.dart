import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_colors.dart';
import '../../core/utils/responsive.dart';
import '../../core/utils/url_utils.dart';
import '../../data/portfolio_data.dart';
import '../providers/nav_provider.dart';
import '../widgets/buttons.dart';
import '../widgets/pressable.dart';

class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    final nav = context.read<NavProvider>();
    final isMobile = Responsive.isMobile(context);
    final year = DateTime.now().year;
    const muted = TextStyle(color: AppColors.textMuted, fontSize: 13);

    return Container(
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: AppColors.border)),
        color: AppColors.surface,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: Responsive.maxContentWidth),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: Responsive.horizontalPadding(context), vertical: 40),
            child: Column(
              children: [
                Flex(
                  direction: isMobile ? Axis.vertical : Axis.horizontal,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Column(
                      crossAxisAlignment: isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
                      children: [
                        Text(PortfolioData.name, style: Theme.of(context).textTheme.titleLarge),
                        const SizedBox(height: 4),
                        const Text(PortfolioData.role, style: TextStyle(color: AppColors.textMuted)),
                        const SizedBox(height: 8),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(width: 8, height: 8, decoration: const BoxDecoration(color: AppColors.success, shape: BoxShape.circle)),
                            const SizedBox(width: 8),
                            const Flexible(
                              child: Text(
                                PortfolioData.availability,
                                textAlign: TextAlign.center,
                                style: TextStyle(color: AppColors.success, fontSize: 12.5, fontWeight: FontWeight.w600),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    if (!isMobile) const Spacer() else const SizedBox(height: 24),
                    (isMobile ? (Widget w) => w : (Widget w) => Flexible(flex: 6, child: w))(Wrap(
                      spacing: 4,
                      alignment: WrapAlignment.center,
                      children: [
                        for (final s in NavSection.values)
                          TextButton(
                            onPressed: () => nav.scrollTo(s),
                            style: TextButton.styleFrom(foregroundColor: AppColors.textSecondary),
                            child: Text(s.label),
                          ),
                      ],
                    )),
                    if (!isMobile) const SizedBox(width: 24) else const SizedBox(height: 24),
                    Wrap(
                      spacing: 8,
                      children: [
                        for (final s in PortfolioData.socials)
                          SocialIconButton(icon: s.icon, tooltip: s.label, size: 40, onTap: () => UrlUtils.open(s.url)),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 32),
                const Divider(color: AppColors.border, height: 1),
                const SizedBox(height: 24),
                Wrap(
                  alignment: WrapAlignment.center,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    Text('© $year ${PortfolioData.name}', style: muted),
                    const Text('·', style: muted),
                    const Text('Built with', style: muted),
                    Icon(FontAwesomeIcons.flutter.data, size: 13, color: AppColors.secondary),
                    const Text('Flutter Web', style: muted),
                    const Text('·', style: muted),
                    _FooterLink(label: 'Source on GitHub', icon: FontAwesomeIcons.github.data, url: PortfolioData.repoUrl),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _FooterLink extends StatelessWidget {
  const _FooterLink({required this.label, required this.icon, required this.url});
  final String label;
  final IconData icon;
  final String url;

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: () => UrlUtils.open(url),
      semanticLabel: label,
      ringRadius: 6,
      builder: (context, s) => Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: s.highlighted ? AppColors.textPrimary : AppColors.textSecondary),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              color: s.highlighted ? AppColors.textPrimary : AppColors.textSecondary,
              fontSize: 13,
              fontWeight: FontWeight.w600,
              decoration: s.highlighted ? TextDecoration.underline : TextDecoration.none,
              decorationColor: AppColors.primary,
            ),
          ),
        ],
      ),
    );
  }
}
