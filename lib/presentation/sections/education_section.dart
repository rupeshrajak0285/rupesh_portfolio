import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../data/models/models.dart';

/// Degree and university, shown inside the About section.
class EducationCard extends StatelessWidget {
  const EducationCard({super.key, required this.education});
  final Education education;

  @override
  Widget build(BuildContext context) {
    final e = education;
    final text = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          if (e.logo != null) ...[
            Container(
              width: 56,
              height: 56,
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
              child: Image.asset(e.logo!, fit: BoxFit.contain, filterQuality: FilterQuality.medium),
            ),
            const SizedBox(width: 18),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(e.degree, style: text.titleLarge!.copyWith(fontSize: 17, height: 1.35)),
                const SizedBox(height: 4),
                Text('${e.institution}, ${e.year}', style: text.bodyMedium),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
