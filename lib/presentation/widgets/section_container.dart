import 'package:flutter/material.dart';

import '../../core/utils/responsive.dart';

/// Full-width section with side margins that grow with the window.
class SectionContainer extends StatelessWidget {
  const SectionContainer({
    super.key,
    required this.child,
    this.sectionKey,
    this.verticalPadding,
    this.topPadding,
    this.background,
  });
  final Widget child;
  final Key? sectionKey;
  final double? verticalPadding;

  /// Overrides the top half of [verticalPadding].
  final double? topPadding;
  final Widget? background;

  @override
  Widget build(BuildContext context) {
    final double pad = verticalPadding ?? Responsive.value<double>(context, mobile: 60, tablet: 80, desktop: 100, wide: 112);
    return Stack(
      key: sectionKey,
      children: [
        if (background != null) Positioned.fill(child: background!),
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: Responsive.maxContentWidth),
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.fromLTRB(
                Responsive.horizontalPadding(context),
                topPadding ?? pad,
                Responsive.horizontalPadding(context),
                pad,
              ),
              child: child,
            ),
          ),
        ),
      ],
    );
  }
}
