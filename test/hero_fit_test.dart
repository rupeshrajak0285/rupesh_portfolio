import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:rupesh_portfolio/core/theme/app_theme.dart';
import 'package:rupesh_portfolio/core/utils/responsive.dart';
import 'package:rupesh_portfolio/presentation/providers/nav_provider.dart';
import 'package:rupesh_portfolio/presentation/sections/hero_section.dart';

/// The first screen must fit inside the browser window, not run off its bottom.
void main() {
  // Browser window sizes (screen minus tabs, address bar and dock or taskbar).
  const windows = [
    Size(1470, 740), Size(1470, 800), Size(1440, 700), Size(1512, 780), Size(1728, 930), // MacBooks
    Size(1280, 600), Size(1366, 625), Size(1536, 700), Size(1920, 940), Size(2560, 1290), // Windows laptops, monitors
    Size(768, 950), Size(820, 1100), Size(1024, 690), Size(1180, 740), Size(1366, 950), // tablets
  ];
  for (final w in windows) {
    testWidgets('hero fits ${w.width.toInt()}x${w.height.toInt()}', (t) async {
      t.view.physicalSize = w;
      t.view.devicePixelRatio = 1;
      addTearDown(t.view.reset);
      await t.pumpWidget(
        ChangeNotifierProvider(
          create: (_) => NavProvider(),
          child: MaterialApp(
            theme: AppTheme.dark,
            builder: Responsive.textScaleBuilder,
            home: Scaffold(body: SingleChildScrollView(child: HeroSection(sectionKey: GlobalKey()))),
          ),
        ),
      );
      await t.pump(const Duration(seconds: 3));
      expect(t.takeException(), isNull);
      expect(t.getSize(find.byType(HeroSection)).height, lessThanOrEqualTo(w.height + .5));
      await t.pumpWidget(const SizedBox());
      await t.pump(const Duration(seconds: 5));
    });
  }
}
