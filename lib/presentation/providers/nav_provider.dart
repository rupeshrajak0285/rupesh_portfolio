import 'package:flutter/material.dart';

import '../../services/visitor_stats.dart';

/// In page order: the active section is the last one scrolled past.
enum NavSection { home, projects, experience, skills, services, engineering, about, contact }

extension NavSectionLabel on NavSection {
  String get label {
    switch (this) {
      case NavSection.home:
        return 'Home';
      case NavSection.projects:
        return 'Work';
      case NavSection.services:
        return 'Services';
      case NavSection.about:
        return 'About';
      case NavSection.engineering:
        return 'Engineering';
      case NavSection.skills:
        return 'Skills';
      case NavSection.experience:
        return 'Experience';
      case NavSection.contact:
        return 'Contact';
    }
  }

  /// Sections in the desktop nav bar; the rest are in the menu and the search.
  bool inBar({required bool compact}) =>
      this != NavSection.home && !(compact && (this == NavSection.engineering || this == NavSection.skills));
}

/// Holds section keys, tracks the active section and drives smooth scrolling.
class NavProvider extends ChangeNotifier {
  NavProvider() {
    for (final s in NavSection.values) {
      keys[s] = GlobalKey(debugLabel: s.name);
    }
  }

  final ScrollController scrollController = ScrollController();
  final Map<NavSection, GlobalKey> keys = {};

  /// Focus for the contact form's first field, so CTAs can "open" the form.
  final FocusNode contactNameFocus = FocusNode(debugLabel: 'contact.name');

  /// Filter the Projects grid should apply (set by the published-work strip).
  final ValueNotifier<String> projectFilter = ValueNotifier('All');

  NavSection _active = NavSection.home;
  NavSection get active => _active;

  bool _scrolled = false;
  bool get scrolled => _scrolled;

  bool _pastHero = false;
  /// True once the hero has scrolled out of view (shows the back-to-top button).
  bool get pastHero => _pastHero;

  double _progress = 0;
  double get progress => _progress;

  void onScroll() {
    if (!scrollController.hasClients) return;
    final offset = scrollController.offset;
    final max = scrollController.position.maxScrollExtent;
    final scrolled = offset > 24;
    final pastHero = offset > _heroHeight() * .85;
    final progress = max == 0 ? 0.0 : (offset / max).clamp(0.0, 1.0);
    if (scrolled != _scrolled || pastHero != _pastHero || (progress - _progress).abs() > 0.004) {
      _scrolled = scrolled;
      _pastHero = pastHero;
      _progress = progress;
      notifyListeners();
    }
    if (!_animating) _updateActiveFromOffsets();
  }

  double _heroHeight() {
    final box = keys[NavSection.home]?.currentContext?.findRenderObject() as RenderBox?;
    return (box != null && box.hasSize) ? box.size.height : 700;
  }

  bool _animating = false;

  /// Picks the last section whose top edge has passed the nav bar.
  void _updateActiveFromOffsets() {
    NavSection? current;
    for (final s in NavSection.values) {
      final ctx = keys[s]?.currentContext;
      final box = ctx?.findRenderObject() as RenderBox?;
      if (box == null || !box.attached) continue;
      final top = box.localToGlobal(Offset.zero).dy;
      if (top <= 140) current = s;
    }
    if (current != null) setActive(current);
  }

  void setActive(NavSection section) {
    if (_active == section) return;
    _active = section;
    VisitorStats.instance.recordSection(section.name);
    notifyListeners();
  }

  Future<void> scrollTo(NavSection section) async {
    final ctx = keys[section]?.currentContext;
    if (ctx == null) return;
    setActive(section);
    _animating = true;
    // Longer trips take a little longer so the motion speed feels constant.
    final box = ctx.findRenderObject() as RenderBox?;
    final distance = box == null ? 1000.0 : box.localToGlobal(Offset.zero).dy.abs();
    final ms = (420 + distance * .12).clamp(450, 950).round();
    await Scrollable.ensureVisible(
      ctx,
      duration: Duration(milliseconds: ms),
      curve: Curves.easeInOutCubic,
      alignment: 0,
    );
    _animating = false;
  }

  /// Scrolls to the contact section and focuses the first form field.
  Future<void> openContactForm({String source = 'hire_cta'}) async {
    contactSource = source;
    await scrollTo(NavSection.contact);
    contactNameFocus.requestFocus();
  }

  /// Which form / CTA led to the next contact submission (`contact_form` when
  /// the visitor scrolled there themselves). Stored on the message so the
  /// e-mail alert can say where the lead came from.
  String contactSource = 'contact_form';

  /// Scrolls to Projects and applies [filter] to the grid.
  Future<void> showProjects(String filter) async {
    projectFilter.value = filter;
    await scrollTo(NavSection.projects);
  }

  @override
  void dispose() {
    scrollController.dispose();
    contactNameFocus.dispose();
    projectFilter.dispose();
    super.dispose();
  }
}
