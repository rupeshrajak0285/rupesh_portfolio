import 'package:flutter/material.dart';

/// Minimal phone bezel around a screenshot.
class DeviceFrame extends StatelessWidget {
  const DeviceFrame({super.key, required this.image, this.width = 160, this.glow});
  final String image;
  final double width;

  /// Kept for callers that tint their backdrop; the frame itself is neutral.
  final Color? glow;

  static const _bezel = .03;
  static const _border = 2.0;

  /// Height for a frame of [width]; the screen inside is 1 : 2.17, like the
  /// screenshots, so tab bars at the bottom are not cut off.
  static double heightFor(double width) {
    const edge = _border * 2;
    final bezel = width * _bezel * 2;
    return (width - bezel - edge) * 2.17 + bezel + edge;
  }

  /// Width of a frame that is [height] tall.
  static double widthFor(double height) => (height + _border * 2 * 1.17) / (2.17 - _bezel * 2 * 1.17);

  @override
  Widget build(BuildContext context) {
    final radius = width * .14;
    return Container(
      width: width,
      height: heightFor(width),
      decoration: BoxDecoration(
        color: const Color(0xFF0B0B0D),
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: const Color(0xFF45454F), width: _border),
        boxShadow: const [BoxShadow(color: Color(0x73000000), blurRadius: 28, offset: Offset(0, 14))],
      ),
      padding: EdgeInsets.all(width * _bezel),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius * .8),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(image, fit: BoxFit.cover, alignment: Alignment.topCenter, filterQuality: FilterQuality.medium),
            Positioned(
              top: width * .028,
              left: 0,
              right: 0,
              child: Center(
                child: Container(
                  width: width * .28,
                  height: width * .07,
                  decoration: BoxDecoration(color: Colors.black, borderRadius: BorderRadius.circular(20)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
