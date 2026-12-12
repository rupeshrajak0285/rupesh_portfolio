import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_colors.dart';
import '../../core/utils/responsive.dart';
import '../providers/nav_provider.dart';
import '../sections/about_section.dart';
import '../sections/contact_section.dart';
import '../sections/education_section.dart';
import '../sections/experience_section.dart';
import '../sections/footer_section.dart';
import '../sections/hero_section.dart';
import '../sections/projects_section.dart';
import '../sections/services_section.dart';
import '../sections/skills_section.dart';
import '../widgets/deferred_build.dart';
import '../widgets/nav_bar.dart';
import '../widgets/particle_background.dart';
import '../widgets/pressable.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    final nav = context.read<NavProvider>();
    nav.scrollController.addListener(nav.onScroll);
  }

  @override
  Widget build(BuildContext context) {
    final nav = context.read<NavProvider>();
    // Fewer constellation nodes on small screens: the painter is O(n²).
    final particles = Responsive.value(context, mobile: 22, tablet: 36, desktop: 55);

    // Sections below the fold are built one frame apart so the first paint
    // only lays out the hero; nav keys live on the sections themselves.
    Widget deferred(int frame, double height, Widget child) =>
        DeferredBuild(frames: frame, placeholderHeight: height, child: child);

    return Scaffold(
      key: _scaffoldKey,
      endDrawer: const MobileMenu(),
      body: Stack(
        children: [
          Positioned.fill(child: RepaintBoundary(child: ParticleBackground(count: particles))),
          Positioned.fill(
            child: Scrollbar(
              controller: nav.scrollController,
              child: SingleChildScrollView(
                controller: nav.scrollController,
                child: Column(
                  children: [
                    HeroSection(sectionKey: nav.keys[NavSection.home]!),
                    deferred(1, 900, AboutSection(sectionKey: nav.keys[NavSection.about]!)),
                    deferred(2, 900, SkillsSection(sectionKey: nav.keys[NavSection.skills]!)),
                    deferred(3, 1200, ExperienceSection(sectionKey: nav.keys[NavSection.experience]!)),
                    deferred(4, 2400, ProjectsSection(sectionKey: nav.keys[NavSection.projects]!)),
                    deferred(5, 1100, ServicesSection(sectionKey: nav.keys[NavSection.services]!)),
                    deferred(6, 600, EducationSection(sectionKey: nav.keys[NavSection.education]!)),
                    deferred(7, 900, ContactSection(sectionKey: nav.keys[NavSection.contact]!)),
                    deferred(8, 240, const FooterSection()),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: NavBar(onMenuTap: () => _scaffoldKey.currentState?.openEndDrawer()),
          ),
          const _BackToTop(),
        ],
      ),
    );
  }
}

/// Floating "back to top" button, shown only once the hero has scrolled away.
class _BackToTop extends StatelessWidget {
  const _BackToTop();

  @override
  Widget build(BuildContext context) {
    final visible = context.select((NavProvider n) => n.pastHero);
    final nav = context.read<NavProvider>();
    return Positioned(
      right: 24,
      bottom: 24,
      child: IgnorePointer(
        ignoring: !visible,
        child: AnimatedScale(
          scale: visible ? 1 : 0,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOutBack,
          child: Tooltip(
            message: 'Back to top',
            child: Pressable(
              onTap: () => nav.scrollTo(NavSection.home),
              semanticLabel: 'Back to top',
              builder: (context, s) => AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: 48,
                height: 48,
                transform: Matrix4.translationValues(0, s.highlighted ? -3 : 0, 0),
                decoration: BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [BoxShadow(color: AppColors.primary.withValues(alpha: s.highlighted ? .6 : .45), blurRadius: 24)],
                ),
                child: const Icon(Icons.keyboard_arrow_up_rounded, color: Colors.white, size: 28),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
