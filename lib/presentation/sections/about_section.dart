import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../core/theme/app_colors.dart';
import '../../core/utils/responsive.dart';
import '../../data/portfolio_data.dart';
import '../widgets/equal_grid.dart';
import '../widgets/hover_card.dart';
import '../widgets/section_container.dart';
import '../widgets/section_header.dart';
import 'education_section.dart';

/// Background on the left, what sets the work apart on the right.
class AboutSection extends StatelessWidget {
  const AboutSection({super.key, required this.sectionKey});
  final Key sectionKey;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final story = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final p in PortfolioData.about)
          Padding(padding: const EdgeInsets.only(bottom: 18), child: Text(p, style: text.bodyLarge!.copyWith(fontSize: 18))),
        const SizedBox(height: 6),
        Wrap(
          spacing: 24,
          runSpacing: 12,
          children: [
            _Fact(icon: FontAwesomeIcons.locationDot.data, text: PortfolioData.location),
            _Fact(icon: FontAwesomeIcons.briefcase.data, text: PortfolioData.availability),
          ],
        ),
        const SizedBox(height: 28),
        const EducationCard(education: PortfolioData.education),
      ],
    );
    final strengths = EqualGrid(
      columns: Responsive.isMobile(context) ? 1 : 2,
      children: [
        for (final (icon, title, detail) in PortfolioData.strengths)
          HoverCard(
            padding: const EdgeInsets.all(26),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(icon, size: 26, color: AppColors.primary),
                const SizedBox(height: 16),
                Text(title, style: text.titleLarge!.copyWith(fontSize: 20)),
                const SizedBox(height: 8),
                Text(detail, style: text.bodyMedium!.copyWith(fontSize: 15.5)),
              ],
            ),
          ),
      ],
    );

    return SectionContainer(
      sectionKey: sectionKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SectionHeader(eyebrow: 'About', title: 'I own the app, not just the screens'),
          const SizedBox(height: 40),
          if (Responsive.isDesktop(context))
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [Expanded(flex: 10, child: story), const SizedBox(width: 64), Expanded(flex: 11, child: strengths)],
            )
          else ...[
            story,
            const SizedBox(height: 32),
            strengths,
          ],
        ],
      ),
    );
  }
}

class _Fact extends StatelessWidget {
  const _Fact({required this.icon, required this.text});
  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) => Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: AppColors.primary),
          const SizedBox(width: 10),
          Flexible(child: Text(text, style: const TextStyle(color: AppColors.textPrimary, fontSize: 15.5, fontWeight: FontWeight.w600))),
        ],
      );
}
