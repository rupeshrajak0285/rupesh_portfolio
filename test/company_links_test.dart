import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:rupesh_portfolio/data/portfolio_data.dart';
import 'package:rupesh_portfolio/services/company_links.dart';
import 'package:rupesh_portfolio/services/firebase_options.dart';
import 'package:rupesh_portfolio/services/visitor_stats.dart';

void main() {
  test('codes are valid, random and readable', () {
    for (final name in ['TCS', 'HP', 'Tata Consultancy Services (Pune) Pvt. Ltd. Head Office Branch', 'टीसीएस', '  A&B  ']) {
      final l = CompanyLinks.create(name);
      expect(CompanyLinks.codePattern.hasMatch(l.code), isTrue, reason: l.code);
      expect(CompanyLinks.codeFrom(CompanyLinks.resumeUrl(l.code)), l.code);
      expect(CompanyLinks.codeFrom(CompanyLinks.portfolioUrl(l.code)), l.code);
    }
    expect(CompanyLinks.create('TCS').code, isNot(CompanyLinks.create('TCS').code));
    expect(CompanyLinks.codeFrom('https://x.y/?c=../../stats'), isNull);
    expect(CompanyLinks.codeFrom('https://x.y/'), isNull);
    expect(CompanyLinks.codeFrom('https://x.y/?c=%FF'), isNull);
  });

  test('cv page, rules and .firebaserc match the app', () {
    final html = File('web/cv/index.html').readAsStringSync();
    expect(html, contains("PROJECT = '${DefaultFirebaseOptions.web.projectId}'"));
    expect(html, contains("API_KEY = '${DefaultFirebaseOptions.web.apiKey}'"));
    expect(html, contains('../assets/${PortfolioData.resumeAsset}'));
    expect(html, contains(CompanyLinks.codePattern.pattern));
    expect(html, contains("'${VisitorStats.ownerKey}'"));
    expect(File('firestore.rules').readAsStringSync(), contains(CompanyLinks.codePattern.pattern));
    expect(File('.firebaserc').readAsStringSync(), contains('"${DefaultFirebaseOptions.web.projectId}"'));
  });

  test('device labels', () {
    const safari = 'AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.0 Mobile/15E148 Safari/604.1';
    expect(VisitorStats.deviceLabel('Mozilla/5.0 (iPhone; CPU iPhone OS 18_0 like Mac OS X) $safari'), 'Mobile · Safari');
    expect(VisitorStats.deviceLabel('Mozilla/5.0 (Windows NT 10.0) AppleWebKit/537.36 Chrome/143.0 Safari/537.36 Edg/143.0'),
        'Desktop · Edge');
    expect(VisitorStats.deviceLabel('Mozilla/5.0 (Linux; Android 16) AppleWebKit/537.36 Chrome/143.0 Mobile Safari/537.36'),
        'Mobile · Chrome');
    expect(VisitorStats.deviceLabel(''), 'Desktop · Other');
  });
}
