import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import 'pressable.dart';

/// Glassmorphic card that lifts, brightens its border and glows on hover.
/// When [onTap] is set it is also keyboard-focusable with a visible ring.
class HoverCard extends StatelessWidget {
  const HoverCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(24),
    this.glow = AppColors.primary,
    this.borderRadius = 24,
    this.lift = 6,
    this.onTap,
    this.onHoverChanged,
    this.semanticLabel,
  });
  final Widget child;
  final EdgeInsetsGeometry padding;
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
          duration: const Duration(milliseconds: 260),
          curve: Curves.easeOutCubic,
          transform: Matrix4.translationValues(0, on ? -lift : 0, 0),
          padding: padding,
          decoration: BoxDecoration(
            gradient: AppColors.cardGradient,
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(borderRadius),
            border: Border.all(color: on ? glow.withValues(alpha: .65) : AppColors.border),
            boxShadow: [
              if (on) ...[
                // outer glow
                BoxShadow(color: glow.withValues(alpha: .22), blurRadius: 40, offset: const Offset(0, 16)),
                // tight border glow
                BoxShadow(color: glow.withValues(alpha: .35), blurRadius: 10, spreadRadius: .5),
              ],
            ],
          ),
          child: child,
        );
      },
    );
  }
}
