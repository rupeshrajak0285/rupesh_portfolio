import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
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
import '../widgets/glow_blob.dart';
import '../widgets/hover_card.dart';
import '../widgets/reveal.dart';
import '../widgets/section_container.dart';
import '../widgets/section_header.dart';
import '../widgets/tag_chip.dart';

/// Set `--dart-define=SHOW_PLACEHOLDER_TESTIMONIALS=true` to preview the
/// sample testimonial cards in a release build.
const bool _showPlaceholders = kDebugMode || bool.fromEnvironment('SHOW_PLACEHOLDER_TESTIMONIALS');

/// "Hire me": services, how I work, CTAs and testimonials.
class ServicesSection extends StatelessWidget {
  const ServicesSection({super.key, required this.sectionKey});
  final Key sectionKey;

  @override
  Widget build(BuildContext context) {
    final columns = Responsive.value(context, mobile: 1, tablet: 2, desktop: 4);
    final isMobile = Responsive.isMobile(context);
    final testimonials = PortfolioData.testimonials.where((t) => !t.placeholder || _showPlaceholders).toList();

    return SectionContainer(
      sectionKey: sectionKey,
      background: Stack(
        children: [
          Positioned(top: 40, left: -240, child: GlowBlob(color: AppColors.accent, size: 560, opacity: .12)),
          Positioned(bottom: -120, right: -200, child: GlowBlob(color: AppColors.navy, size: 620, opacity: .4)),
        ],
      ),
      child: Column(
        children: [
          const SectionHeader(
            eyebrow: 'hire me',
            title: 'Available for senior Flutter roles and freelance projects',
            subtitle: 'Four ways I can help, from a green-field app to a release that refuses to ship.',
          ),
          const SizedBox(height: AppSpacing.l),
          Reveal(
            child: Wrap(
              alignment: WrapAlignment.center,
              spacing: AppSpacing.s,
              runSpacing: AppSpacing.s,
              children: [for (final e in PortfolioData.engagementTypes) TagChip(e, color: AppColors.success)],
            ),
          ),
          const SizedBox(height: AppSpacing.xxl),
          LayoutBuilder(
            builder: (context, constraints) {
              const gap = AppSpacing.m;
              final width = (constraints.maxWidth - gap * (columns - 1)) / columns;
              return Wrap(
                spacing: gap,
                runSpacing: gap,
                children: [
                  for (var i = 0; i < PortfolioData.services.length; i++)
                    SizedBox(
                      width: width,
                      child: Reveal(
                        delay: Duration(milliseconds: 80 * (i % columns)),
                        child: _ServiceCard(service: PortfolioData.services[i]),
                      ),
                    ),
                ],
              );
            },
          ),
          const SizedBox(height: AppSpacing.xxl),
          Reveal(child: _HowIWorkBanner(compact: isMobile)),
          if (testimonials.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.section),
            Reveal(
              child: Text(
                '// kind_words',
                style: GoogleFonts.jetBrainsMono(color: AppColors.primary, fontSize: 13, fontWeight: FontWeight.w600),
              ),
            ),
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

class _ServiceCard extends StatelessWidget {
  const _ServiceCard({required this.service});
  final Service service;

  @override
  Widget build(BuildContext context) {
    final s = service;
    return HoverCard(
      glow: s.color,
      padding: const EdgeInsets.all(AppSpacing.l),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: s.color.withValues(alpha: .14),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: s.color.withValues(alpha: .35)),
            ),
            child: Icon(s.icon, size: 20, color: s.color),
          ),
          const SizedBox(height: AppSpacing.m),
          Text(s.title, style: Theme.of(context).textTheme.titleLarge!.copyWith(fontSize: 19)),
          const SizedBox(height: AppSpacing.s),
          Text(s.description, style: Theme.of(context).textTheme.bodyMedium!.copyWith(fontSize: 14)),
          const SizedBox(height: AppSpacing.m),
          for (final b in s.bullets)
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.s),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(padding: const EdgeInsets.only(top: 4), child: Icon(FontAwesomeIcons.check.data, size: 12, color: s.color)),
                  const SizedBox(width: AppSpacing.s),
                  Expanded(child: Text(b, style: const TextStyle(color: AppColors.textPrimary, fontSize: 13.5, height: 1.5))),
                ],
              ),
            ),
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
      crossAxisAlignment: compact ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      children: [
        Text('How I work', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: AppSpacing.s),
        Text(
          PortfolioData.howIWork,
          textAlign: compact ? TextAlign.center : TextAlign.start,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ],
    );
    final actions = Wrap(
      alignment: compact ? WrapAlignment.center : WrapAlignment.end,
      spacing: AppSpacing.m,
      runSpacing: AppSpacing.m,
      children: [
        PrimaryButton(
          label: 'Start a project',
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
        borderRadius: BorderRadius.circular(AppSpacing.radius),
        border: Border.all(color: AppColors.primary.withValues(alpha: .35)),
        gradient: LinearGradient(
          colors: [AppColors.navy.withValues(alpha: .35), AppColors.surface.withValues(alpha: .8)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [BoxShadow(color: AppColors.primary.withValues(alpha: .15), blurRadius: 48, offset: const Offset(0, 16))],
      ),
      child: compact
          ? Column(children: [text, const SizedBox(height: AppSpacing.l), actions])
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
                decoration: BoxDecoration(gradient: AppColors.primaryGradient, borderRadius: BorderRadius.circular(12)),
                clipBehavior: Clip.antiAlias,
                child: t.avatar != null
                    ? Image.asset(t.avatar!, fit: BoxFit.cover)
                    : Center(
                        child: Text(
                          t.name.isEmpty ? '?' : t.name.substring(0, 1),
                          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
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
