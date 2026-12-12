import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../core/theme/app_colors.dart';
import '../../core/utils/responsive.dart';
import '../../core/utils/url_utils.dart';
import '../../data/models/models.dart';
import '../../data/portfolio_data.dart';
import '../widgets/hover_card.dart';
import '../widgets/reveal.dart';
import '../widgets/section_container.dart';
import '../widgets/section_header.dart';
import '../widgets/tag_chip.dart';

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key, required this.sectionKey});
  final Key sectionKey;

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    return SectionContainer(
      sectionKey: sectionKey,
      child: Column(
        children: [
          const SectionHeader(
            eyebrow: 'experience',
            title: 'Professional journey',
            subtitle: 'Four-plus years of shipping production apps across Odoo ERP, CRM, healthcare, fintech and EdTech.',
          ),
          const SizedBox(height: 56),
          for (var i = 0; i < PortfolioData.experiences.length; i++)
            _TimelineItem(
              experience: PortfolioData.experiences[i],
              isLast: i == PortfolioData.experiences.length - 1,
              compact: isMobile,
            ),
        ],
      ),
    );
  }
}

class _TimelineItem extends StatefulWidget {
  const _TimelineItem({required this.experience, required this.isLast, required this.compact});
  final Experience experience;
  final bool isLast;
  final bool compact;

  @override
  State<_TimelineItem> createState() => _TimelineItemState();
}

class _TimelineItemState extends State<_TimelineItem> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final e = widget.experience;
    final visible = _expanded ? e.highlights : e.highlights.take(3).toList();

    final card = Reveal(
      offset: const Offset(40, 0),
      child: HoverCard(
        glow: e.isCurrent ? AppColors.secondary : AppColors.primary,
        padding: EdgeInsets.all(widget.compact ? 20 : 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Flex(
              direction: widget.compact ? Axis.vertical : Axis.horizontal,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _CompanyLogo(logo: e.logo, company: e.company),
                SizedBox(width: widget.compact ? 0 : 16, height: widget.compact ? 14 : 0),
                // flex 0 in the vertical (compact) layout: the column has
                // unbounded height there, so the block must size itself.
                Flexible(
                  flex: widget.compact ? 0 : 1,
                  fit: widget.compact ? FlexFit.loose : FlexFit.tight,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Flexible(
                            child: Text(e.role, style: Theme.of(context).textTheme.titleLarge),
                          ),
                          if (e.isCurrent) ...[
                            const SizedBox(width: 10),
                            const TagChip('Current', color: AppColors.success, small: true),
                          ],
                        ],
                      ),
                      const SizedBox(height: 4),
                      MouseRegion(
                        cursor: e.companyUrl != null ? SystemMouseCursors.click : MouseCursor.defer,
                        child: GestureDetector(
                          onTap: e.companyUrl != null ? () => UrlUtils.open(e.companyUrl!) : null,
                          child: Text(
                            e.company,
                            style: const TextStyle(
                              color: AppColors.secondary,
                              fontWeight: FontWeight.w600,
                              fontSize: 15,
                            ),
                          ),
                        ),
                      ),
                      if (e.tagline != null) ...[
                        const SizedBox(height: 2),
                        Text(e.tagline!, style: const TextStyle(color: AppColors.textMuted, fontSize: 13)),
                      ],
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 14,
                        runSpacing: 6,
                        children: [
                          _Meta(icon: FontAwesomeIcons.calendar.data, text: e.period),
                          _Meta(icon: FontAwesomeIcons.hourglassHalf.data, text: _durationLabel(e.period)),
                          _Meta(icon: FontAwesomeIcons.locationDot.data, text: e.location),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            AnimatedSize(
              duration: const Duration(milliseconds: 350),
              curve: Curves.easeOutCubic,
              alignment: Alignment.topCenter,
              child: Column(
                children: [
                  for (final h in visible)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            margin: const EdgeInsets.only(top: 9),
                            width: 6,
                            height: 6,
                            decoration: const BoxDecoration(
                              gradient: AppColors.primaryGradient,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(child: Text(h, style: Theme.of(context).textTheme.bodyMedium)),
                        ],
                      ),
                    ),
                ],
              ),
            ),
            if (e.highlights.length > 3)
              TextButton.icon(
                onPressed: () => setState(() => _expanded = !_expanded),
                style: TextButton.styleFrom(foregroundColor: AppColors.secondary, padding: EdgeInsets.zero),
                icon: AnimatedRotation(
                  turns: _expanded ? .5 : 0,
                  duration: const Duration(milliseconds: 250),
                  child: const Icon(Icons.expand_more_rounded, size: 20),
                ),
                label: Text(_expanded ? 'Show less' : 'Show ${e.highlights.length - 3} more'),
              ),
            if (e.products.isNotEmpty) ...[
              const SizedBox(height: 12),
              _LabelledChips(
                label: 'Shipped',
                children: [for (final p in e.products) TagChip(p, small: true, color: AppColors.secondary)],
              ),
            ],
            const SizedBox(height: 12),
            _LabelledChips(
              label: 'Stack',
              children: [for (final t in e.tech) TagChip(t, small: true, color: AppColors.textSecondary)],
            ),
          ],
        ),
      ),
    );

    if (widget.compact) {
      return Padding(padding: const EdgeInsets.only(bottom: 24), child: card);
    }

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 60,
            child: Column(
              children: [
                Container(
                  width: 18,
                  height: 18,
                  decoration: BoxDecoration(
                    gradient: AppColors.primaryGradient,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(color: AppColors.primary.withValues(alpha: .6), blurRadius: 14),
                    ],
                  ),
                ).animate(onPlay: (c) => e.isCurrent ? c.repeat(reverse: true) : null).scale(
                      begin: const Offset(1, 1),
                      end: const Offset(1.25, 1.25),
                      duration: 1.seconds,
                    ),
                if (!widget.isLast)
                  Expanded(
                    child: Container(
                      width: 2,
                      margin: const EdgeInsets.symmetric(vertical: 6),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [AppColors.primary.withValues(alpha: .6), AppColors.primary.withValues(alpha: .05)],
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          Expanded(
            child: Padding(padding: const EdgeInsets.only(bottom: 32), child: card),
          ),
        ],
      ),
    );
  }
}

class _CompanyLogo extends StatelessWidget {
  const _CompanyLogo({required this.logo, required this.company});
  final String? logo;
  final String company;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56,
      constraints: const BoxConstraints(minWidth: 56, maxWidth: 150),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: .25), blurRadius: 12, offset: const Offset(0, 4))],
      ),
      clipBehavior: Clip.antiAlias,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      child: logo != null
          ? Image.asset(logo!, fit: BoxFit.contain, filterQuality: FilterQuality.medium)
          : Center(
              child: Text(
                company.substring(0, 1),
                style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.w800, fontSize: 22),
              ),
            ),
    );
  }
}

class _Meta extends StatelessWidget {
  const _Meta({required this.icon, required this.text});
  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 12, color: AppColors.textMuted),
        const SizedBox(width: 6),
        Text(text, style: const TextStyle(color: AppColors.textMuted, fontSize: 13)),
      ],
    );
  }
}

class _LabelledChips extends StatelessWidget {
  const _LabelledChips({required this.label, required this.children});
  final String label;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 5, right: 10),
          child: Text(
            label.toUpperCase(),
            style: const TextStyle(color: AppColors.textMuted, fontSize: 10, fontWeight: FontWeight.w700, letterSpacing: 1.2),
          ),
        ),
        Expanded(child: Wrap(spacing: 8, runSpacing: 8, children: children)),
      ],
    );
  }
}

const _months = {'jan': 1, 'feb': 2, 'mar': 3, 'apr': 4, 'may': 5, 'jun': 6, 'jul': 7, 'aug': 8, 'sep': 9, 'oct': 10, 'nov': 11, 'dec': 12};

/// Turns a period like `Jun 2026 – Present` into `7 mos` / `2 yrs 10 mos`
/// (inclusive of both months, the way LinkedIn counts). Falls back to an
/// empty string when the period cannot be parsed.
String _durationLabel(String period) {
  final parts = period.split(RegExp(r'\s*[–—-]\s*'));
  if (parts.length != 2) return '';
  (int, int)? parse(String s) {
    final m = RegExp(r'([A-Za-z]{3})[a-z]*\s+(\d{4})').firstMatch(s.trim());
    if (m == null) return null;
    final mo = _months[m.group(1)!.toLowerCase()];
    if (mo == null) return null;
    return (int.parse(m.group(2)!), mo);
  }
  final start = parse(parts[0]);
  final now = DateTime.now();
  final end = parts[1].toLowerCase().contains('present') ? (now.year, now.month) : parse(parts[1]);
  if (start == null || end == null) return '';
  final total = (end.$1 - start.$1) * 12 + (end.$2 - start.$2) + 1;
  if (total <= 0) return '';
  final y = total ~/ 12, m = total % 12;
  final out = <String>[];
  if (y > 0) out.add('$y ${y == 1 ? 'yr' : 'yrs'}');
  if (m > 0) out.add('$m ${m == 1 ? 'mo' : 'mos'}');
  return out.join(' ');
}
