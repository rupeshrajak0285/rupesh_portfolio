import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_colors.dart';
import '../../data/portfolio_data.dart';
import '../../services/project_links.dart';
import '../providers/nav_provider.dart';
import '../sections/about_section.dart';
import '../sections/contact_section.dart';
import '../sections/engineering_section.dart';
import '../sections/experience_section.dart';
import '../sections/footer_section.dart';
import '../sections/hero_section.dart';
import '../sections/overview_section.dart';
import '../sections/projects_section.dart';
import '../sections/services_section.dart';
import '../sections/skills_section.dart';
import '../widgets/command_palette.dart';
import '../widgets/deferred_build.dart';
import '../widgets/intro_card.dart';
import '../widgets/nav_bar.dart';
import '../widgets/page_backdrop.dart';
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
    HardwareKeyboard.instance.addHandler(_onKey);
    // A shared project link (`/?project=…`) opens straight on its case study.
    final linked = ProjectLinks.takeFrom(PortfolioData.projects);
    if (linked != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) openProject(context, linked);
      });
    }
  }

  @override
  void dispose() {
    HardwareKeyboard.instance.removeHandler(_onKey);
    super.dispose();
  }

  void _openSearch() => CommandPalette.show(context, context.read<NavProvider>());

  bool _onKey(KeyEvent e) {
    final keys = HardwareKeyboard.instance;
    if (e is! KeyDownEvent || e.logicalKey != LogicalKeyboardKey.keyK) return false;
    if (!keys.isControlPressed && !keys.isMetaPressed) return false;
    // Not on top of another dialog; still handled, so the browser stays put.
    if (ModalRoute.of(context)?.isCurrent ?? false) _openSearch();
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final nav = context.read<NavProvider>();

    // Sections below the fold are built one frame apart so the first paint
    // only lays out the hero; nav keys live on the sections themselves.
    Widget deferred(int frame, double height, Widget child) => DeferredBuild(frames: frame, placeholderHeight: height, child: child);

    return Scaffold(
      key: _scaffoldKey,
      endDrawer: const MobileMenu(),
      body: Stack(
        children: [
          const Positioned.fill(child: RepaintBoundary(child: PageBackdrop())),
          Positioned.fill(
            child: Scrollbar(
              controller: nav.scrollController,
              child: SingleChildScrollView(
                controller: nav.scrollController,
                child: Column(
                  children: [
                    HeroSection(sectionKey: nav.keys[NavSection.home]!),
                    const OverviewSection(),
                    deferred(1, 2400, ProjectsSection(sectionKey: nav.keys[NavSection.projects]!)),
                    deferred(2, 1400, ExperienceSection(sectionKey: nav.keys[NavSection.experience]!)),
                    deferred(3, 800, SkillsSection(sectionKey: nav.keys[NavSection.skills]!)),
                    deferred(4, 1800, ServicesSection(sectionKey: nav.keys[NavSection.services]!)),
                    deferred(5, 1300, EngineeringSection(sectionKey: nav.keys[NavSection.engineering]!)),
                    deferred(6, 900, AboutSection(sectionKey: nav.keys[NavSection.about]!)),
                    deferred(7, 800, ContactSection(sectionKey: nav.keys[NavSection.contact]!)),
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
            child: NavBar(onMenuTap: () => _scaffoldKey.currentState?.openEndDrawer(), onSearch: _openSearch),
          ),
          const _BackToTop(),
          const IntroPrompt(),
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
                decoration: BoxDecoration(color: s.highlighted ? AppColors.secondary : AppColors.primary, shape: BoxShape.circle),
                child: const Icon(Icons.keyboard_arrow_up_rounded, color: AppColors.onPrimary, size: 28),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
