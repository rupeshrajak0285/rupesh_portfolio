import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/utils/responsive.dart';
import 'reveal.dart';

/// Small uppercase label with an amber dot, used above titles and lists.
class Eyebrow extends StatelessWidget {
  const Eyebrow(this.label, {super.key, this.boxed = false});
  final String label;
  final bool boxed;

  @override
  Widget build(BuildContext context) {
    final row = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(width: 6, height: 6, decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle)),
        const SizedBox(width: 9),
        Flexible(
          child: Text(
            label,
            style: TextStyle(
              color: boxed ? AppColors.textPrimary : AppColors.textMuted,
              fontSize: 13,
              fontWeight: FontWeight.w600,
              letterSpacing: .2,
            ),
          ),
        ),
      ],
    );
    if (!boxed) return row;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: AppColors.border),
      ),
      child: row,
    );
  }
}

/// Section title on the left, one-paragraph summary on the right (below on phones).
class SectionHeader extends StatelessWidget {
  const SectionHeader({super.key, required this.eyebrow, required this.title, this.subtitle});
  final String eyebrow;
  final String title;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final isDesktop = Responsive.isDesktop(context);
    final heading = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Eyebrow(eyebrow, boxed: true),
        const SizedBox(height: 18),
        Semantics(
          header: true,
          child: Text(title, style: text.displayMedium!.copyWith(fontSize: Responsive.value(context, mobile: 32, tablet: 42, desktop: 50, wide: 54))),
        ),
      ],
    );
    final sub = subtitle == null ? null : Text(subtitle!, style: text.bodyLarge);
    return Reveal(
      child: isDesktop
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(flex: 13, child: heading),
                const SizedBox(width: 64),
                Expanded(flex: 8, child: Padding(padding: const EdgeInsets.only(bottom: 6), child: sub ?? const SizedBox.shrink())),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(width: double.infinity, child: heading),
                if (sub != null) ...[const SizedBox(height: 16), sub],
              ],
            ),
    );
  }
}
