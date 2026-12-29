import 'package:flutter/material.dart';


/// Fixed page background: a faint grid that fades out towards the bottom.
class PageBackdrop extends StatelessWidget {
  const PageBackdrop({super.key});

  @override
  Widget build(BuildContext context) =>
      const IgnorePointer(child: CustomPaint(painter: _GridPainter(), child: SizedBox.expand()));
}

class _GridPainter extends CustomPainter {
  const _GridPainter();

  static const _step = 72.0;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..strokeWidth = 1
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Color(0x0DFFFFFF), Color(0x05FFFFFF)],
      ).createShader(Offset.zero & size);
    for (var x = _step; x < size.width; x += _step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (var y = _step; y < size.height; y += _step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }

  }

  @override
  bool shouldRepaint(_GridPainter old) => false;
}
