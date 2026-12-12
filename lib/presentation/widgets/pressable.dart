import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';

/// Hover + keyboard-focus state for a tappable widget.
class PressableState {
  const PressableState({required this.hovered, required this.focused});
  final bool hovered;
  final bool focused;
  bool get highlighted => hovered || focused;
}

/// Makes any widget clickable, hoverable and keyboard-accessible (Tab to
/// focus, Enter / Space to activate) and draws a focus ring around it without
/// changing its layout. Use the builder to react to hover / focus.
class Pressable extends StatefulWidget {
  const Pressable({
    super.key,
    required this.builder,
    this.onTap,
    this.onHoverChanged,
    this.semanticLabel,
    this.ringRadius = 14,
    this.ringColor = AppColors.primary,
    this.cursor,
  });

  final Widget Function(BuildContext context, PressableState state) builder;
  final VoidCallback? onTap;
  final ValueChanged<bool>? onHoverChanged;
  final String? semanticLabel;
  final double ringRadius;
  final Color ringColor;
  final MouseCursor? cursor;

  @override
  State<Pressable> createState() => _PressableState();
}

class _PressableState extends State<Pressable> {
  bool _hover = false;
  bool _focus = false;

  void _setHover(bool v) {
    if (v == _hover) return;
    setState(() => _hover = v);
    widget.onHoverChanged?.call(v);
  }

  @override
  Widget build(BuildContext context) {
    final enabled = widget.onTap != null;
    final child = widget.builder(context, PressableState(hovered: _hover, focused: _focus));
    return Semantics(
      button: enabled,
      label: widget.semanticLabel,
      child: FocusableActionDetector(
        enabled: enabled,
        mouseCursor: widget.cursor ?? (enabled ? SystemMouseCursors.click : MouseCursor.defer),
        onShowHoverHighlight: _setHover,
        onShowFocusHighlight: (v) => setState(() => _focus = v),
        actions: {
          ActivateIntent: CallbackAction<ActivateIntent>(onInvoke: (_) {
            widget.onTap?.call();
            return null;
          }),
        },
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: widget.onTap,
          child: CustomPaint(
            foregroundPainter: _focus ? _FocusRingPainter(widget.ringRadius, widget.ringColor) : null,
            child: child,
          ),
        ),
      ),
    );
  }
}

class _FocusRingPainter extends CustomPainter {
  _FocusRingPainter(this.radius, this.color);
  final double radius;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = (Offset.zero & size).inflate(4);
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..color = color;
    canvas.drawRRect(RRect.fromRectAndRadius(rect, Radius.circular(radius + 4)), paint);
  }

  @override
  bool shouldRepaint(covariant _FocusRingPainter old) => old.radius != radius || old.color != color;
}
