import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rupesh_portfolio/data/models/company_link.dart';
import 'package:rupesh_portfolio/data/models/contact_message.dart';
import 'package:rupesh_portfolio/data/models/day_stats.dart';
import 'package:rupesh_portfolio/data/models/visit.dart';
import 'package:rupesh_portfolio/presentation/pages/admin_page.dart';
import 'package:rupesh_portfolio/services/admin_service.dart';
import 'package:rupesh_portfolio/services/company_links.dart';
import 'package:rupesh_portfolio/services/visitor_stats.dart';

class FakeAdmin implements AdminService {
  FakeAdmin({this.owner = true});
  final bool owner;
  bool ownerMarked = false;
  final _auth = StreamController<bool>();
  final _links = StreamController<List<CompanyLink>>.broadcast();
  final saved = <CompanyLink>[
    const CompanyLink(name: 'TCS', code: 'tcs-abc234', linkedin: 'https://www.linkedin.com/in/asha', resumeOpens: 2, portfolioViews: 1, days: {'2026-12-24': 1, '2026-12-25': 2}),
  ];

  @override
  Stream<bool> get signedIn => (_auth..add(false)).stream;
  @override
  Future<void> signIn() async => _auth.add(true);
  @override
  Future<void> signOut() async => _auth.add(false);
  @override
  void markOwner() => ownerMarked = true;

  @override
  Future<List<DayStats>> stats(int days) async {
    if (!owner) throw Exception('[cloud_firestore/permission-denied]');
    return [
      for (final (i, id) in VisitorStats.lastDayIds(days).indexed)
        DayStats(
          day: id,
          views: 3 + i * 2,
          uniques: 1 + i,
          resumeClicks: i % 3,
          referrers: {'linkedin_com': i, 'a-very-long-referrer-host-name_example_org': 1},
          sections: {'about': i, 'projects': 2},
        ),
    ];
  }

  @override
  Stream<List<Visit>> visits() => Stream.value([
        Visit(event: 'resume', at: DateTime(2026, 12, 25, 16, 5), source: '(direct)', device: 'Mobile · Chrome', zone: 'Asia/Kolkata', link: 'tcs-abc234'),
        Visit(event: 'intro', at: DateTime(2026, 12, 25, 15), device: 'Desktop · Chrome', source: 'linkedin_com', name: 'Asha Rao', linkedin: 'https://www.linkedin.com/in/a-very-long-profile-name-for-wrapping-12345678'),
        for (var i = 0; i < 13; i++)
          Visit(event: 'portfolio', at: DateTime(2026, 12, 24), source: 'linkedin_com', device: 'Desktop · Safari', returning: true),
      ]);

  @override
  Stream<List<ContactMessage>> messages() => Stream.value([
        ContactMessage(name: 'Asha', email: 'asha.long.address@example-company.com', subject: 'Flutter role', message: 'Can we talk? ' * 20, company: 'TCS', at: DateTime(2026, 12, 25, 9)),
      ]);

  @override
  Stream<List<CompanyLink>> links() async* {
    yield List.of(saved);
    yield* _links.stream;
  }

  @override
  Future<void> addLink(CompanyLink link) async => _links.add(List.of(saved..insert(0, link)));
  @override
  Future<void> removeLink(String code) async => _links.add(List.of(saved..removeWhere((l) => l.code == code)));
}

void main() {
  Future<void> settle(WidgetTester t) async {
    for (var i = 0; i < 6; i++) {
      await t.pump(const Duration(milliseconds: 200));
    }
  }

  for (final w in [320.0, 414.0, 800.0, 1280.0]) {
    Future<void> open(WidgetTester t, Widget page) async {
      t.view.physicalSize = Size(w, 900);
      t.view.devicePixelRatio = 1;
      addTearDown(t.view.reset);
      await t.pumpWidget(MaterialApp(home: page));
      await settle(t);
    }

    testWidgets('no Firebase, then wrong account @$w', (t) async {
      await open(t, const AdminPage());
      expect(find.text('Could not connect to Firebase.'), findsOneWidget);

      final other = FakeAdmin(owner: false);
      await open(t, AdminPage(key: UniqueKey(), service: other));
      await t.tap(find.text('Sign in with Google'));
      await settle(t);
      expect(find.text('This Google account cannot open this page.'), findsOneWidget);
      expect(find.text('PAGE VIEWS'), findsNothing);
      expect(other.ownerMarked, isFalse);
      await t.tap(find.text('Sign out'));
      await settle(t);
      expect(find.text('Sign in with Google'), findsOneWidget);
    });

    testWidgets('dashboard, visits and links @$w', (t) async {
      String? copied;
      t.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, (c) async {
        if (c.method == 'Clipboard.setData') copied = c.arguments['text'] as String;
        return null;
      });
      final admin = FakeAdmin();
      await open(t, AdminPage(service: admin));
      expect(find.text('PAGE VIEWS'), findsNothing);
      await t.tap(find.text('Sign in with Google'));
      await settle(t);
      expect(find.text('PAGE VIEWS'), findsOneWidget);
      expect(admin.ownerMarked, isTrue);

      final list = find.byType(SingleChildScrollView).first;
      Future<void> show(Finder f) async {
        await t.dragUntilVisible(f, list, const Offset(0, -150));
        await t.ensureVisible(f);
        await settle(t);
      }

      await show(find.text('Flutter role'));
      expect(find.textContaining('Can we talk?'), findsOneWidget);
      await show(find.text('TCS opened the resume'));
      expect(find.text('25 Dec, 4:05 PM · Mobile · Chrome · Asia/Kolkata · from a direct link'), findsOneWidget);
      expect(find.text('Someone visited the portfolio'), findsNWidgets(8));
      expect(find.text('Asha Rao left their name'), findsOneWidget);
      expect(find.text('linkedin.com/in/asha'), findsOneWidget);
      await show(find.text('Show all 15'));

      await show(find.text('Resume 2 · Portfolio 1 · last opened 2026-12-25'));
      await t.tap(find.text('Copy resume link'));
      await settle(t);
      expect(copied, CompanyLinks.resumeUrl('tcs-abc234'));
      await t.pump(const Duration(seconds: 5));
      await settle(t);

      await t.enterText(find.byType(TextField).first, 'Infosys');
      await t.enterText(find.byType(TextField).last, 'example.com/x');
      await t.testTextInput.receiveAction(TextInputAction.done);
      await settle(t);
      expect(find.text('Use a link like linkedin.com/in/name'), findsOneWidget);
      expect(admin.saved, hasLength(1));
      await t.enterText(find.byType(TextField).last, 'linkedin.com/in/ravi/?x=1');
      await t.testTextInput.receiveAction(TextInputAction.done);
      await settle(t);
      expect(admin.saved.first.name, 'Infosys');
      expect(admin.saved.first.linkedin, 'https://www.linkedin.com/in/ravi');
      await show(find.text('Not opened yet'));

      await show(find.text('Remove').last);
      await t.tap(find.text('Remove').last);
      await settle(t);
      await t.tap(find.widgetWithText(TextButton, 'Cancel'));
      await settle(t);
      expect(admin.saved, hasLength(2));
      await t.tap(find.text('Remove').last);
      await settle(t);
      await t.tap(find.descendant(of: find.byType(AlertDialog), matching: find.text('Remove')));
      await settle(t);
      expect(admin.saved.single.name, 'Infosys');

      await show(find.text('Top referrers'));
      // Back up: the live lists must still be there, not loading again.
      await t.drag(list, const Offset(0, 6000));
      await settle(t);
      expect(find.text('Flutter role'), findsOneWidget);
      expect(t.takeException(), isNull);
    });
  }
}
