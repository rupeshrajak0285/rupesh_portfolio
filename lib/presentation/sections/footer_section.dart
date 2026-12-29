import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_colors.dart';
import '../../core/utils/responsive.dart';
import '../../core/utils/url_utils.dart';
import '../../data/portfolio_data.dart';
import '../providers/nav_provider.dart';
import '../widgets/buttons.dart';
import 'hero_section.dart' show AvailabilityLine;

class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    final nav = context.read<NavProvider>();
    final year = DateTime.now().year;
    const muted = TextStyle(color: AppColors.textMuted, fontSize: 14);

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
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 32,
                  runSpacing: 24,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(PortfolioData.name, style: Theme.of(context).textTheme.titleLarge),
                        const SizedBox(height: 4),
                        Text(PortfolioData.role, style: Theme.of(context).textTheme.bodyMedium),
                        const SizedBox(height: 8),
                        const AvailabilityLine(),
                      ],
                    ),
                    Wrap(
                      children: [
                        for (final s in NavSection.values)
                          TextButton(
                            onPressed: () => nav.scrollTo(s),
                            style: TextButton.styleFrom(foregroundColor: AppColors.textSecondary),
                            child: Text(s.label),
                          ),
                      ],
                    ),
                    Wrap(
                      spacing: 8,
                      children: [
                        for (final s in PortfolioData.socials) SocialIconButton(icon: s.icon, tooltip: s.label, size: 42, onTap: () => UrlUtils.open(s.url)),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 32),
                const Divider(color: AppColors.border, height: 1),
                const SizedBox(height: 24),
                Wrap(
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    Text('© $year ${PortfolioData.name}', style: muted),
                    const Text('·', style: muted),
                    const Text('Built with', style: muted),
                    Icon(FontAwesomeIcons.flutter.data, size: 13, color: AppColors.primary),
                    const Text('Flutter Web', style: muted),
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
