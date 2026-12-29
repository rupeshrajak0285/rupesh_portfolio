import 'package:flutter/material.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app.dart';
import 'services/firebase_service.dart';
import 'services/company_links.dart';
import 'services/project_links.dart';
import 'services/visitor_stats.dart';
import 'core/theme/fa_icons_keep.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  usePathUrlStrategy();
  GoogleFonts.config.allowRuntimeFetching = true;
  ProjectLinks.pending; // same for ?project=
  CompanyLinks.visitCode; // read ?c= before the router rewrites the URL
  // Not awaited: Firebase and the counters must never delay first paint.
  FirebaseService.instance.init();
  FirebaseService.instance.logEvent('portfolio_open');
  VisitorStats.instance.recordPageView();
  // Keeps every Font Awesome glyph the site uses in the icon subset.
  assert(faIconsKeepAlive.isNotEmpty);
  if (faIconsKeepAlive.isEmpty) debugPrint('fa icons');
  runApp(const PortfolioApp());
}
