import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:rupesh_portfolio/core/theme/app_theme.dart';
import 'package:rupesh_portfolio/core/utils/responsive.dart';
import 'package:rupesh_portfolio/presentation/pages/home_page.dart';
import 'package:rupesh_portfolio/presentation/providers/nav_provider.dart';
import 'package:rupesh_portfolio/presentation/sections/hero_section.dart';

/// The page is a Stack of positioned layers: one unpositioned child would
/// shrink all of it, leaving a blank site.
void main() {
  for (final size in const [Size(390, 780), Size(1440, 760)]) {
    testWidgets('home page fills ${size.width.toInt()}x${size.height.toInt()}', (t) async {
      t.view.devicePixelRatio = 1;
      t.view.physicalSize = size;
      addTearDown(t.view.reset);
      await t.pumpWidget(ChangeNotifierProvider(
        create: (_) => NavProvider(),
        child: MaterialApp(theme: AppTheme.dark, builder: Responsive.textScaleBuilder, home: const HomePage()),
      ));
      await t.pump(const Duration(milliseconds: 50));
      expect(t.getSize(find.byType(HeroSection)).width, size.width);
      expect(t.getSize(find.byType(SingleChildScrollView).first), size);
      await t.pumpWidget(const SizedBox());
      await t.pump(const Duration(seconds: 2));
    });
  }
}
