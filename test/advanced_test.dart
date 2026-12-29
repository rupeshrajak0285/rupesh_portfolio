import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rupesh_portfolio/data/engineering_data.dart';
import 'package:rupesh_portfolio/data/portfolio_data.dart';
import 'package:rupesh_portfolio/presentation/sections/engineering_section.dart';
import 'package:rupesh_portfolio/presentation/widgets/command_palette.dart';
import 'package:rupesh_portfolio/presentation/widgets/dart_code.dart';
import 'package:rupesh_portfolio/services/project_links.dart';

void main() {
  test('every project link opens its own project, once', () {
    for (final p in PortfolioData.projects) {
      ProjectLinks.pending = ProjectLinks.slugFrom(Uri.parse(ProjectLinks.urlFor(p)));
      expect(ProjectLinks.takeFrom(PortfolioData.projects), same(p));
      expect(ProjectLinks.takeFrom(PortfolioData.projects), isNull);
    }
    expect(ProjectLinks.slugFrom(Uri.parse('https://x.io/?project=%FF')), isNull);
    ProjectLinks.pending = 'nope';
    expect(ProjectLinks.takeFrom(PortfolioData.projects), isNull);
  });

  test('systems point at real projects and highlighting keeps the code', () {
    for (final s in EngineeringData.systems) {
      expect(PortfolioData.projects.where((p) => p.title == s.project), hasLength(1));
      expect(DartCode.highlight(s.code).map((x) => x.text).join(), s.code);
    }
  });

  for (final width in [360.0, 1400.0]) {
    testWidgets('engineering: pick a system and a step @$width', (t) async {
      t.view.physicalSize = Size(width, 4000);
      t.view.devicePixelRatio = 1;
      addTearDown(t.view.reset);
      await t.pumpWidget(MaterialApp(home: Scaffold(body: SingleChildScrollView(child: EngineeringSection(sectionKey: GlobalKey())))));
      await t.pump(const Duration(seconds: 2));
      final gps = EngineeringData.systems[1];
      await t.tap(find.text(gps.name));
      await t.pump(const Duration(milliseconds: 300));
      expect(find.text(gps.nodes[0].detail), findsOneWidget);
      await t.tap(find.text(gps.nodes[2].title));
      await t.pump(const Duration(milliseconds: 300));
      expect(find.text(gps.nodes[2].detail), findsOneWidget);
      expect(find.text(gps.nodes[0].detail), findsNothing);
      await t.pumpWidget(const SizedBox());
      await t.pump(const Duration(seconds: 2));
    });
  }

  testWidgets('palette: filter, arrows and Enter', (t) async {
    final ran = <String>[];
    PaletteCommand c(String l, [String k = '']) => PaletteCommand(l, '', Icons.abc, () => ran.add(l), keywords: k);
    final all = [c('Resume'), for (var i = 0; i < 20; i++) c('App $i', 'odoo'), c('Fleet', 'odoo maps')];
    PaletteCommand? picked;
    await t.pumpWidget(MaterialApp(
      home: Builder(builder: (context) => TextButton(onPressed: () async => picked = await showDialog(context: context, builder: (_) => CommandPalette(commands: all)), child: const Text('open'))),
    ));
    Future<void> open() async {
      await t.tap(find.text('open'));
      await t.pumpAndSettle();
    }

    await open();
    await t.sendKeyEvent(LogicalKeyboardKey.arrowUp); // wraps to the last row and scrolls to it
    await t.pumpAndSettle();
    expect(find.text('Fleet'), findsOneWidget);
    await t.testTextInput.receiveAction(TextInputAction.done);
    await t.pumpAndSettle();
    expect(picked?.label, 'Fleet');

    await open();
    await t.enterText(find.byType(TextField), 'maps odoo');
    await t.pump();
    expect(find.text('Resume'), findsNothing);
    await t.tap(find.text('Fleet'));
    await t.pumpAndSettle();
    expect(picked?.label, 'Fleet');

    await open();
    await t.enterText(find.byType(TextField), 'zzz');
    await t.pump();
    expect(find.textContaining('Nothing found'), findsOneWidget);
    await t.testTextInput.receiveAction(TextInputAction.done);
    await t.pump();
    expect(t.takeException(), isNull);
  });
}
