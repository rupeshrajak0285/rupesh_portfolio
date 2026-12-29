import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/utils/responsive.dart';
import '../../core/utils/url_utils.dart';
import '../../data/models/models.dart';
import '../../data/portfolio_data.dart';
import '../../services/firebase_service.dart';
import '../providers/nav_provider.dart';
import '../widgets/buttons.dart';
import '../widgets/equal_grid.dart';
import '../widgets/hover_card.dart';
import '../widgets/project/project_parts.dart' show CheckItem;
import '../widgets/reveal.dart';
import '../widgets/section_container.dart';
import '../widgets/section_header.dart';
import '../widgets/tag_chip.dart';

/// Set `--dart-define=SHOW_PLACEHOLDER_TESTIMONIALS=true` to preview the
/// sample testimonial cards in a release build.
const bool _showPlaceholders = kDebugMode || bool.fromEnvironment('SHOW_PLACEHOLDER_TESTIMONIALS');

/// What I take on, how a project runs, the hire CTA and testimonials.
class ServicesSection extends StatelessWidget {
  const ServicesSection({super.key, required this.sectionKey});
  final Key sectionKey;

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    final testimonials = PortfolioData.testimonials.where((t) => !t.placeholder || _showPlaceholders).toList();

    return SectionContainer(
      sectionKey: sectionKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SectionHeader(
            eyebrow: 'Services',
            title: 'Everything your Flutter app needs, from one developer',
            subtitle: 'Development, testing, store release and support. Full-time, contract or freelance, for a new app or one that is already live.',
          ),
          const SizedBox(height: AppSpacing.xxl),
          EqualGrid(
            columns: Responsive.value(context, mobile: 1, tablet: 2, desktop: 3, wide: 4),
            children: [for (final s in PortfolioData.services) _ServiceCard(service: s)],
          ),
          const SizedBox(height: AppSpacing.section),
          Text('How a project runs', style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: AppSpacing.l),
          const _ProcessStrip(),
          const SizedBox(height: AppSpacing.xxl),
          _HowIWorkBanner(compact: isMobile),
          if (testimonials.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.section),
            Text('What people say', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: AppSpacing.m),
            LayoutBuilder(
              builder: (context, constraints) {
                final cols = Responsive.value(context, mobile: 1, tablet: 2, desktop: 3);
                const gap = AppSpacing.m;
                final width = (constraints.maxWidth - gap * (cols - 1)) / cols;
                return Wrap(
                  spacing: gap,
                  runSpacing: gap,
                  alignment: WrapAlignment.center,
                  children: [
                    for (var i = 0; i < testimonials.length; i++)
                      SizedBox(
                        width: width,
                        child: Reveal(
                          delay: Duration(milliseconds: 80 * (i % cols)),
                          child: _TestimonialCard(testimonial: testimonials[i]),
                        ),
                      ),
                  ],
                );
              },
            ),
          ],
        ],
      ),
    );
  }
}

/// Plan, develop, test, deploy, support: a row on wide screens, a list on phones.
class _ProcessStrip extends StatelessWidget {
  const _ProcessStrip();

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return EqualGrid(
      columns: Responsive.value(context, mobile: 1, tablet: 3, desktop: 5),
      gap: AppSpacing.l,
      children: [
        for (final (i, (title, detail)) in PortfolioData.process.indexed)
          Container(
            padding: const EdgeInsets.only(top: AppSpacing.m),
            decoration: const BoxDecoration(border: Border(top: BorderSide(color: AppColors.primary, width: 2))),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('${i + 1}. $title', style: text.titleLarge!.copyWith(fontSize: 19)),
                const SizedBox(height: AppSpacing.xs),
                Text(detail, style: text.bodyMedium),
              ],
            ),
          ),
      ],
    );
  }
}

class _ServiceCard extends StatelessWidget {
  const _ServiceCard({required this.service});
  final Service service;

  @override
  Widget build(BuildContext context) {
    final s = service;
    final text = Theme.of(context).textTheme;
    return HoverCard(
      padding: const EdgeInsets.all(26),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppColors.surfaceElevated,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.borderStrong),
            ),
            child: Icon(s.icon, size: 22, color: AppColors.primary),
          ),
          const SizedBox(height: 18),
          Text(s.title, style: text.titleLarge!.copyWith(fontSize: 21)),
          const SizedBox(height: AppSpacing.s),
          Text(s.description, style: text.bodyMedium!.copyWith(fontSize: 15.5)),
          const SizedBox(height: 18),
          for (final b in s.bullets) CheckItem(b, fontSize: 15),
        ],
      ),
    );
  }
}

class _HowIWorkBanner extends StatelessWidget {
  const _HowIWorkBanner({required this.compact});
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final nav = context.read<NavProvider>();
    final text = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Have a role or a project in mind?', style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: AppSpacing.s),
        Text(
          PortfolioData.howIWork,
          style: Theme.of(context).textTheme.bodyLarge,
        ),
        const SizedBox(height: AppSpacing.m),
        Wrap(
          spacing: AppSpacing.s,
          runSpacing: AppSpacing.s,
          children: [for (final e in PortfolioData.engagementTypes) TagChip(e)],
        ),
      ],
    );
    final actions = Wrap(
      alignment: compact ? WrapAlignment.start : WrapAlignment.end,
      spacing: AppSpacing.m,
      runSpacing: AppSpacing.m,
      children: [
        PrimaryButton(
          label: 'Hire me',
          icon: FontAwesomeIcons.paperPlane.data,
          onPressed: () {
            FirebaseService.instance.logEvent('hire_cta', {'source': 'services'});
            nav.openContactForm();
          },
        ),
        OutlineButton(
          label: 'Email me',
          icon: FontAwesomeIcons.envelope.data,
          onPressed: () => UrlUtils.email(PortfolioData.email, subject: PortfolioData.enquirySubject),
        ),
      ],
    );

    return Container(
      padding: EdgeInsets.all(compact ? AppSpacing.l : AppSpacing.xl),
      decoration: BoxDecoration(
        color: AppColors.surfaceElevated,
        borderRadius: BorderRadius.circular(AppSpacing.radius),
        border: Border.all(color: AppColors.borderStrong),
      ),
      child: compact
          ? Column(crossAxisAlignment: CrossAxisAlignment.start, children: [text, const SizedBox(height: AppSpacing.l), actions])
          : Row(
              children: [
                Expanded(flex: 7, child: text),
                const SizedBox(width: AppSpacing.xl),
                Expanded(flex: 5, child: actions),
              ],
            ),
    );
  }
}

class _TestimonialCard extends StatelessWidget {
  const _TestimonialCard({required this.testimonial});
  final Testimonial testimonial;

  @override
  Widget build(BuildContext context) {
    final t = testimonial;
    return HoverCard(
      glow: AppColors.secondary,
      padding: const EdgeInsets.all(AppSpacing.l),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(FontAwesomeIcons.quoteLeft.data, size: 18, color: AppColors.primary.withValues(alpha: .8)),
              const Spacer(),
              if (t.placeholder) const TagChip('Placeholder · replace me', color: AppColors.warning, small: true),
            ],
          ),
          const SizedBox(height: AppSpacing.m),
          Text(t.quote, style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: AppColors.textPrimary, fontStyle: FontStyle.italic)),
          const SizedBox(height: AppSpacing.m),
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(12)),
                clipBehavior: Clip.antiAlias,
                child: t.avatar != null
                    ? Image.asset(t.avatar!, fit: BoxFit.cover)
                    : Center(
                        child: Text(
                          t.name.isEmpty ? '?' : t.name.substring(0, 1),
                          style: const TextStyle(color: AppColors.onPrimary, fontWeight: FontWeight.w700),
                        ),
                      ),
              ),
              const SizedBox(width: AppSpacing.m - 4),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(t.name, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14.5)),
                    Text(
                      [t.role, if (t.company != null) t.company!].join(' · '),
                      style: const TextStyle(color: AppColors.textMuted, fontSize: 12.5),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
