import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rupesh_portfolio/data/models/day_stats.dart';
import 'package:rupesh_portfolio/presentation/pages/admin_page.dart';
import 'package:rupesh_portfolio/services/visitor_stats.dart';

/// The /admin route must render without layout errors at every width: the
/// "not enabled" notice, the passphrase gate and the dashboard with data.
void main() {
  Future<List<DayStats>> fake(int days) async => [
        for (final (i, id) in VisitorStats.lastDayIds(days).indexed)
          DayStats(
            day: id,
            views: 3 + i * 2,
            uniques: 1 + i,
            resumeClicks: i % 3,
            contactSubmissions: i % 5 == 0 ? 1 : 0,
            referrers: {'linkedin_com': i, '(direct)': 2, 'a-very-long-referrer-host-name_example_org': 1},
            sections: {'about': i, 'projects': 2, 'contact': 1},
          ),
      ];

  for (final w in [320.0, 414.0, 800.0, 1280.0]) {
    /// Pumps [page], runs [act], and returns the framework errors raised
    /// meanwhile. All `expect`s happen after FlutterError.onError is restored.
    Future<List<String>> pump(WidgetTester t, Widget page, Future<void> Function() act) async {
      t.view.physicalSize = Size(w, 900);
      t.view.devicePixelRatio = 1;
      final errs = <String>[];
      final old = FlutterError.onError;
      FlutterError.onError = (d) => errs.add(d.exceptionAsString());
      try {
        await t.pumpWidget(MaterialApp(home: page));
        await t.pump(const Duration(seconds: 1));
        await act();
      } finally {
        FlutterError.onError = old;
      }
      return errs;
    }

    testWidgets('admin notice @$w', (t) async {
      final errs = await pump(t, const AdminPage(passphrase: ''), () async {});
      expect(errs, isEmpty);
      expect(find.textContaining('not enabled'), findsOneWidget);
    });

    testWidgets('admin gate + dashboard @$w', (t) async {
      final seen = <String, bool>{};
      final errs = await pump(t, AdminPage(passphrase: 'pw', loadStats: fake), () async {
        seen['gate'] = find.textContaining('passphrase').evaluate().isNotEmpty;
        await t.enterText(find.byType(TextField), 'nope');
        await t.tap(find.text('Unlock'));
        await t.pump();
        seen['wrong'] = find.text('Wrong passphrase').evaluate().isNotEmpty;
        await t.enterText(find.byType(TextField), 'pw');
        await t.tap(find.text('Unlock'));
        // One frame subscribes the FutureBuilder, the next shows the data.
        await t.pump();
        await t.pump();
        await t.pump(const Duration(seconds: 1));
        seen['tiles'] = find.text('PAGE VIEWS').evaluate().isNotEmpty;
        // Lazy ListView: on narrow screens the lists sit below the fold.
        await t.dragUntilVisible(find.text('Top referrers'), find.byType(ListView), const Offset(0, -250));
        seen['referrers'] = find.text('Top referrers').evaluate().isNotEmpty;
        await t.drag(find.byType(ListView), const Offset(0, 3000));
        await t.pump();
        await t.tap(find.text('30 days'));
        await t.pump();
        await t.pump();
        await t.pump(const Duration(seconds: 1));
        seen['30d'] = find.text('PAGE VIEWS').evaluate().isNotEmpty;
      });
      expect(errs, isEmpty, reason: 'layout errors @$w');
      expect(seen, {'gate': true, 'wrong': true, 'tiles': true, 'referrers': true, '30d': true});
    });
  }
}
