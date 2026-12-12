import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:rupesh_portfolio/presentation/providers/nav_provider.dart';
import 'package:rupesh_portfolio/data/portfolio_data.dart';
import 'package:rupesh_portfolio/presentation/sections/about_section.dart';
import 'package:rupesh_portfolio/presentation/sections/contact_section.dart';
import 'package:rupesh_portfolio/presentation/sections/education_section.dart';
import 'package:rupesh_portfolio/presentation/sections/experience_section.dart';
import 'package:rupesh_portfolio/presentation/sections/footer_section.dart';
import 'package:rupesh_portfolio/presentation/sections/hero_section.dart';
import 'package:rupesh_portfolio/presentation/sections/projects_section.dart';
import 'package:rupesh_portfolio/presentation/sections/services_section.dart';
import 'package:rupesh_portfolio/presentation/sections/skills_section.dart';
import 'package:rupesh_portfolio/presentation/widgets/published_strip.dart';
import 'package:rupesh_portfolio/presentation/widgets/tech_marquee.dart';

void main() {
  final builders = <String, Widget Function()>{
    'hero': () => HeroSection(sectionKey: GlobalKey()),
    'marquee': () => TechMarquee(items: [for (final n in ['Provider', 'GetX', 'Riverpod', 'iOS', 'Flutter Web', 'Twilio Voice', 'BLoC', 'Firebase']) (Icons.code, n)]),
    'about': () => AboutSection(sectionKey: GlobalKey()),
    'skills': () => SkillsSection(sectionKey: GlobalKey()),
    'experience': () => ExperienceSection(sectionKey: GlobalKey()),
    'projects': () => ProjectsSection(sectionKey: GlobalKey()),
    'services': () => ServicesSection(sectionKey: GlobalKey()),
    'published': () => const PublishedStrip(),
    'education': () => EducationSection(sectionKey: GlobalKey()),
    'contact': () => ContactSection(sectionKey: GlobalKey()),
    'footer': () => const FooterSection(),
    for (final p in PortfolioData.projects) 'dialog:${p.title}': () => ProjectDetailDialog(project: p),
  };
  for (final w in [320.0, 414.0, 600.0, 1024.0, 1600.0]) {
    for (final e in builders.entries) {
      testWidgets('${e.key} @$w', (t) async {
        t.view.physicalSize = Size(w, 900);
        t.view.devicePixelRatio = 1;
        final errs = <String>[];
        final old = FlutterError.onError;
        FlutterError.onError = (d) {
          final m = d.exceptionAsString();
          errs.add(m.split('\n').first + ' | ' + ((d.informationCollector?.call().map((x) => x.toString()).join(' ') ?? '') + (d.exception is FlutterError ? (d.exception as FlutterError).diagnostics.map((x) => x.toString()).where((s) => s.contains('lib/') || s.contains('creator') || s.contains('Row') || s.contains('Column') || s.contains('Wrap')).take(3).join(' ~ ') : '')));
        };
        await t.pumpWidget(ChangeNotifierProvider(create: (_) => NavProvider(), child: MaterialApp(home: Scaffold(body: SingleChildScrollView(child: e.value())))));
        await t.pump(const Duration(seconds: 3));
        await t.pumpWidget(const SizedBox());
        await t.pump(const Duration(seconds: 5));
        FlutterError.onError = old;
        final real = errs.where((s) => !s.contains('Timer') && !s.contains('timersPending')).toList();
        expect(real, isEmpty, reason: '${e.key} @$w');
      });
    }
  }
}
