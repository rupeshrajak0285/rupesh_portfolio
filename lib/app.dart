import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/theme/app_theme.dart';
import 'core/utils/responsive.dart';
import 'presentation/pages/admin_page.dart';
import 'presentation/pages/home_page.dart';
import 'presentation/providers/nav_provider.dart';

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  static Route<void> _route(RouteSettings settings) {
    final path = (settings.name ?? '/').split('?').first.replaceAll(RegExp(r'/+$'), '');
    final isAdmin = path == '/admin';
    return PageRouteBuilder(
      settings: settings,
      pageBuilder: (_, __, ___) => isAdmin ? const AdminPage() : const HomePage(),
      transitionDuration: Duration.zero,
    );
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => NavProvider(),
      child: MaterialApp(
        title: 'Rupesh Rajak · Software Engineer | Flutter & .NET',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.dark,
        builder: Responsive.textScaleBuilder,
        scrollBehavior: const MaterialScrollBehavior().copyWith(scrollbars: false),
        // `/admin` is the private stats page; every other path is the one-page site.
        onGenerateRoute: _route,
        // Build only the requested page: the default would stack "/" under
        // "/admin", laying out the whole home page behind the dashboard.
        onGenerateInitialRoutes: (name) => [_route(RouteSettings(name: name))],
      ),
    );
  }
}
