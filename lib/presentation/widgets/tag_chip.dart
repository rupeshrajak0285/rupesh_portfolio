import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';

/// Neutral label. A [color] other than the default tints it, for status only.
class TagChip extends StatelessWidget {
  const TagChip(this.label, {super.key, this.color, this.small = false});
  final String label;
  final Color? color;
  final bool small;

  @override
  Widget build(BuildContext context) {
    final c = color;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: small ? 10 : 13, vertical: small ? 5 : 7),
      decoration: BoxDecoration(
        color: c?.withValues(alpha: .1) ?? AppColors.surfaceElevated,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: c?.withValues(alpha: .35) ?? AppColors.border),
      ),
      child: Text(
        label,
        style: TextStyle(color: c ?? AppColors.textSecondary, fontSize: small ? 12.5 : 13.5, fontWeight: FontWeight.w500, height: 1.3),
      ),
    );
  }
}
