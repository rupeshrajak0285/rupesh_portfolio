import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../core/theme/app_colors.dart';
import '../../core/utils/responsive.dart';
import '../../core/utils/url_utils.dart';
import '../../data/models/models.dart';
import '../../data/portfolio_data.dart';
import '../widgets/hover_card.dart';
import '../widgets/pressable.dart';
import '../widgets/project/project_parts.dart' show CheckItem;
import '../widgets/section_container.dart';
import '../widgets/section_header.dart';
import '../widgets/tag_chip.dart';

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key, required this.sectionKey});
  final Key sectionKey;

  @override
  Widget build(BuildContext context) {
    return SectionContainer(
      sectionKey: sectionKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SectionHeader(
            eyebrow: 'Experience',
            title: '4+ years of production software',
            subtitle: 'In-house and client products across Odoo ERP, CRM, healthcare, FinTech and EdTech.',
          ),
          const SizedBox(height: 40),
          for (final (i, e) in PortfolioData.experiences.indexed) ...[
            if (i > 0) const SizedBox(height: 16),
            _ExperienceCard(experience: e),
          ],
        ],
      ),
    );
  }
}

/// Company and dates on the left, the work on the right (stacked on phones).
class _ExperienceCard extends StatefulWidget {
  const _ExperienceCard({required this.experience});
  final Experience experience;

  @override
  State<_ExperienceCard> createState() => _ExperienceCardState();
}

class _ExperienceCardState extends State<_ExperienceCard> {
  static const _folded = 4;
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final e = widget.experience;
    final isMobile = Responsive.isMobile(context);
    final text = Theme.of(context).textTheme;
    final visible = _expanded ? e.highlights : e.highlights.take(_folded);

    final company = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            _CompanyLogo(logo: e.logo, company: e.company),
            if (e.isCurrent) ...[const SizedBox(width: 12), const TagChip('Current', color: AppColors.success, small: true)],
          ],
        ),
        const SizedBox(height: 18),
        Text(e.role, style: text.titleLarge),
        const SizedBox(height: 4),
        Pressable(
          onTap: e.companyUrl == null ? null : () => UrlUtils.open(e.companyUrl!),
          semanticLabel: e.company,
          ringRadius: 6,
          builder: (context, s) => Text(
            e.company,
            style: TextStyle(
              color: AppColors.primary,
              fontWeight: FontWeight.w600,
              fontSize: 15.5,
              height: 1.4,
              decoration: s.highlighted && e.companyUrl != null ? TextDecoration.underline : null,
              decorationColor: AppColors.primary,
            ),
          ),
        ),
        if (e.tagline != null) ...[const SizedBox(height: 4), Text(e.tagline!, style: text.bodyMedium)],
        const SizedBox(height: 16),
        _Meta(icon: FontAwesomeIcons.calendar.data, text: '${e.period} (${_durationLabel(e.period)})'),
        // A bare country says nothing useful.
        if (e.location.contains(',')) ...[const SizedBox(height: 8), _Meta(icon: FontAwesomeIcons.locationDot.data, text: e.location)],
      ],
    );

    final work = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final h in visible) CheckItem(h, fontSize: 15.5),
        if (e.highlights.length > _folded)
          TextButton.icon(
            onPressed: () => setState(() => _expanded = !_expanded),
            icon: Icon(_expanded ? Icons.expand_less_rounded : Icons.expand_more_rounded, size: 20),
            label: Text(_expanded ? 'Show less' : 'Show ${e.highlights.length - _folded} more'),
          ),
        if (e.products.isNotEmpty) ...[
          const SizedBox(height: 14),
          _LabelledChips(label: 'Apps', items: e.products),
        ],
        const SizedBox(height: 14),
        _LabelledChips(label: 'Stack', items: e.tech),
      ],
    );

    return HoverCard(
      lift: 0,
      padding: EdgeInsets.all(isMobile ? 22 : 34),
      child: isMobile
          ? Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [company, const SizedBox(height: 22), work])
          : Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [Expanded(flex: 7, child: company), const SizedBox(width: 48), Expanded(flex: 16, child: work)],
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
      children: [
        Icon(icon, size: 14, color: AppColors.textMuted),
        const SizedBox(width: 10),
        Expanded(child: Text(text, style: const TextStyle(color: AppColors.textSecondary, fontSize: 14.5))),
      ],
    );
  }
}

class _LabelledChips extends StatelessWidget {
  const _LabelledChips({required this.label, required this.items});
  final String label;
  final List<String> items;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 5),
          child: SizedBox(width: 56, child: Text(label, style: const TextStyle(color: AppColors.textMuted, fontSize: 14, fontWeight: FontWeight.w600))),
        ),
        Expanded(child: Wrap(spacing: 8, runSpacing: 8, children: [for (final i in items) TagChip(i, small: true)])),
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
