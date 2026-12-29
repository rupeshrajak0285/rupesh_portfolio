import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';

class GradientText extends StatelessWidget {
  const GradientText(
    this.text, {
    super.key,
    this.style,
    this.gradient = AppColors.heroGradient,
    this.textAlign,
  });
  final String text;
  final TextStyle? style;
  final Gradient gradient;
  final TextAlign? textAlign;

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      blendMode: BlendMode.srcIn,
      shaderCallback: (bounds) => gradient.createShader(
        Rect.fromLTWH(0, 0, bounds.width, bounds.height),
      ),
      // Tight line heights let descenders (p, j) hang below the text box, where
      // the mask does not reach; the padding extends the mask over them.
      child: Padding(
        padding: EdgeInsets.only(bottom: (style?.fontSize ?? 14) * .12),
        child: Text(text, style: style, textAlign: textAlign),
      ),
    );
  }
}
