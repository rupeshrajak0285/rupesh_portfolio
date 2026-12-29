import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';

/// A short Dart sample with light syntax colouring.
class DartCode extends StatelessWidget {
  const DartCode({super.key, required this.file, required this.code});
  final String file, code;

  static final _token = RegExp(
    r"(//[^\n]*)|('[^'\n]*')|\b(abstract|interface|class|static|const|final|get|return|required|extends|implements|this|bool|int|void)\b|\b([A-Z]\w*)\b|\b(\d+)\b|(\w+)(?=\()",
  );

  static const _colors = [AppColors.codeComment, AppColors.codeString, AppColors.codeKeyword, AppColors.codeType, AppColors.codeNumber, AppColors.codeFunction];

  static List<TextSpan> highlight(String code) {
    final spans = <TextSpan>[];
    var at = 0;
    for (final m in _token.allMatches(code)) {
      if (m.start > at) spans.add(TextSpan(text: code.substring(at, m.start)));
      final group = [for (var i = 1; i <= _colors.length; i++) i].firstWhere((i) => m.group(i) != null);
      spans.add(
        TextSpan(
          text: m.group(0),
          style: TextStyle(color: _colors[group - 1]),
        ),
      );
      at = m.end;
    }
    if (at < code.length) spans.add(TextSpan(text: code.substring(at)));
    return spans;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 10),
            child: Wrap(
              spacing: 12,
              children: [
                Text(
                  file,
                  style: const TextStyle(fontFamily: AppTheme.mono, color: AppColors.textSecondary, fontSize: 12.5),
                ),
                const Text('simplified', style: TextStyle(color: AppColors.textMuted, fontSize: 12.5)),
              ],
            ),
          ),
          const Divider(height: 1, color: AppColors.border),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.all(16),
            child: Text.rich(
              TextSpan(children: highlight(code)),
              softWrap: false,
              style: const TextStyle(fontFamily: AppTheme.mono, color: AppColors.codeText, fontSize: 13, height: 1.6),
            ),
          ),
        ],
      ),
    );
  }
}
