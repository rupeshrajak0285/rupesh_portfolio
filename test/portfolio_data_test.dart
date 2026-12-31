import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:rupesh_portfolio/data/portfolio_data.dart';

void main() {
  final pubspec = File('pubspec.yaml').readAsStringSync();

  test('project titles are unique', () {
    final titles = PortfolioData.projects.map((p) => p.title).toList();
    expect(titles.toSet().length, titles.length);
  });

  for (final p in PortfolioData.projects) {
    test('${p.title}: role, responsibilities and assets are complete', () {
      expect(p.role, isNotNull);
      expect(p.responsibilities, isNotEmpty);
      expect(p.metrics.length, lessThanOrEqualTo(3));
      for (final a in [if (p.icon != null) p.icon!, if (p.image != null) p.image!, ...p.screenshots]) {
        expect(File(a).existsSync(), isTrue, reason: 'missing file $a');
        final dir = a.substring(0, a.lastIndexOf('/') + 1);
        expect(pubspec, anyOf(contains('- $dir\n'), contains('- $a\n')), reason: '$a is not listed in pubspec.yaml');
      }
    });
  }

  test('the ASP.NET filter finds the backend work', () {
    final titles = PortfolioData.projects.where((p) => p.tags.contains('ASP.NET')).map((p) => p.title);
    expect(titles, ['OctaveHI · Investor Portal', 'Employee Management API']);
  });

  test('the Odoo Store count matches the store links', () {
    final listed = PortfolioData.projects.where((p) => p.odooUrl != null).length;
    expect(PortfolioData.stats.firstWhere((s) => s.label == 'Odoo Store apps').value, listed);
  });
}
