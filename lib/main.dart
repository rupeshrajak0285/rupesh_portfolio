import 'package:flutter/material.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app.dart';
import 'services/firebase_service.dart';
import 'services/visitor_stats.dart';
import 'core/theme/fa_icons_keep.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  usePathUrlStrategy();
  GoogleFonts.config.allowRuntimeFetching = true;
  await FirebaseService.instance.init();
  // Not awaited: the counter must never delay first paint.
  VisitorStats.instance.recordPageView();
  // Keeps every Font Awesome glyph the site uses in the icon subset.
  assert(faIconsKeepAlive.isNotEmpty);
  if (faIconsKeepAlive.isEmpty) debugPrint('fa icons');
  runApp(const PortfolioApp());
}
