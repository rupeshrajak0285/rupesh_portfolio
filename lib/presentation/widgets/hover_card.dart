import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import 'pressable.dart';

/// Solid card that lifts slightly and brightens its border on hover.
/// When [onTap] is set it is also keyboard-focusable with a visible ring.
class HoverCard extends StatelessWidget {
  const HoverCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(24),
    this.glow = AppColors.primary,
    this.borderRadius = 20,
    this.lift = 3,
    this.onTap,
    this.onHoverChanged,
    this.semanticLabel,
  });
  final Widget child;
  final EdgeInsetsGeometry padding;

  /// Border and focus-ring colour on hover.
  final Color glow;
  final double borderRadius;
  final double lift;
  final VoidCallback? onTap;
  final ValueChanged<bool>? onHoverChanged;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: onTap,
      onHoverChanged: onHoverChanged,
      semanticLabel: semanticLabel,
      ringRadius: borderRadius,
      ringColor: glow,
      builder: (context, s) {
        final on = s.highlighted;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOutCubic,
          transform: Matrix4.translationValues(0, on ? -lift : 0, 0),
          padding: padding,
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(borderRadius),
            border: Border.all(color: on ? glow.withValues(alpha: .55) : AppColors.border),
          ),
          child: child,
        );
      },
    );
  }
}
