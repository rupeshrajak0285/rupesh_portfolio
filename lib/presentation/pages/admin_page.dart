import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../data/models/company_link.dart';
import '../../data/models/contact_message.dart';
import '../../data/models/day_stats.dart';
import '../../data/models/visit.dart';
import '../../services/admin_service.dart';
import '../../services/firebase_service.dart';
import '../widgets/buttons.dart';
import '../widgets/company_links_panel.dart';
import '../widgets/hover_card.dart';
import '../widgets/message_list.dart';
import '../widgets/visit_list.dart';

/// Private visitor dashboard at `/admin`, behind Google sign-in.
///
/// Anyone may sign in, but firestore.rules return data only to the owner's
/// account; others get the "cannot open" notice.
class AdminPage extends StatefulWidget {
  const AdminPage({super.key, this.service});

  /// Defaults to Firebase; tests inject a fake.
  final AdminService? service;

  @override
  State<AdminPage> createState() => _AdminPageState();
}

class _AdminPageState extends State<AdminPage> {
  AdminService? _service;
  Stream<bool>? _signedIn;
  bool _connecting = true;
  String? _signInError;
  int _range = 7;
  Future<List<DayStats>>? _future;
  Stream<List<Visit>>? _visits;
  Stream<List<CompanyLink>>? _links;
  Stream<List<ContactMessage>>? _messages;

  @override
  void initState() {
    super.initState();
    _connect();
  }

  Future<void> _connect() async {
    await FirebaseService.instance.ready;
    if (!mounted) return;
    setState(() {
      _service = widget.service ?? (FirebaseService.instance.isReady ? FirebaseAdminService() : null);
      _signedIn = _service?.signedIn;
      _connecting = false;
    });
  }

  Future<void> _signIn() async {
    setState(() => _signInError = null);
    try {
      await _service!.signIn();
    } catch (e) {
      if (mounted) setState(() => _signInError = 'Sign-in did not finish: $e');
    }
  }

  Future<void> _signOut() async {
    await _service!.signOut();
    if (mounted) setState(() => _future = null);
  }

  // Always load 2× the range so the deltas compare against the previous period.
  void _load() {
    final service = _service!;
    final f = service.stats(_range * 2);
    _future = f;
    f.then((_) => service.markOwner(), onError: (_) {});
    _visits ??= service.visits();
    _links ??= service.links();
    _messages ??= service.messages();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 980),
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.l),
              child: _connecting
                  ? const Center(child: CircularProgressIndicator(color: AppColors.primary))
                  : _signedIn == null
                  ? _notice('Could not connect to Firebase.', 'Check your connection and reload the page.')
                  : StreamBuilder<bool>(
                      stream: _signedIn,
                      builder: (context, snap) {
                        if (snap.data == null) return const Center(child: CircularProgressIndicator(color: AppColors.primary));
                        if (snap.data == false) {
                          _future = null;
                          _visits = null;
                          _links = null;
                          _messages = null;
                          return _notice(
                            'Visitor stats',
                            _signInError ?? 'Private page. Sign in with the owner\'s Google account.',
                            action: PrimaryButton(label: 'Sign in with Google', icon: FontAwesomeIcons.unlock.data, onPressed: _signIn),
                          );
                        }
                        if (_future == null) _load();
                        return _dashboard(context);
                      },
                    ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _notice(String title, String body, {Widget? action}) => Center(
        child: HoverCard(
          lift: 0,
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(FontAwesomeIcons.lock.data, color: AppColors.textMuted, size: 28),
              const SizedBox(height: AppSpacing.m),
              Text(title, style: Theme.of(context).textTheme.titleLarge, textAlign: TextAlign.center),
              const SizedBox(height: AppSpacing.s),
              Text(body, style: const TextStyle(color: AppColors.textSecondary), textAlign: TextAlign.center),
              if (action != null) ...[const SizedBox(height: AppSpacing.l), action],
            ],
          ),
        ),
      );

  Widget _dashboard(BuildContext context) {
    return FutureBuilder<List<DayStats>>(
      future: _future,
      builder: (context, snap) {
        if (snap.hasError) {
          final denied = '${snap.error}'.contains('permission-denied');
          return _notice(
            denied ? 'This Google account cannot open this page.' : 'Could not load stats.',
            denied ? 'Sign out and use the owner\'s account.' : '${snap.error}',
            action: OutlineButton(label: 'Sign out', onPressed: _signOut),
          );
        }
        // FutureBuilder keeps the previous data while a new range loads, so
        // check the length too, not just hasData.
        final all = snap.data;
        if (snap.connectionState != ConnectionState.done || all == null || all.length < _range * 2) {
          return const Center(child: CircularProgressIndicator(color: AppColors.primary));
        }
        final current = StatsSummary(all.sublist(all.length - _range));
        final previous = StatsSummary(all.sublist(0, all.length - _range));
        final period = '${current.days.first.day} → ${current.days.last.day}';

        // Not a lazy ListView: cards scrolled out of view would lose their live
        // stream and come back stuck on "loading".
        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
            Wrap(
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: AppSpacing.m,
              runSpacing: AppSpacing.s,
              children: [
                Text('Visitor stats', style: Theme.of(context).textTheme.headlineMedium),
                Text(period, style: const TextStyle(color: AppColors.textMuted)),
                SegmentedButton<int>(
                  segments: const [
                    ButtonSegment(value: 7, label: Text('7 days')),
                    ButtonSegment(value: 30, label: Text('30 days')),
                  ],
                  selected: {_range},
                  onSelectionChanged: (s) => setState(() {
                    _range = s.first;
                    _load();
                  }),
                ),
                IconButton(
                  tooltip: 'Refresh',
                  onPressed: () => setState(_load),
                  icon: Icon(FontAwesomeIcons.arrowsRotate.data, size: 16, color: AppColors.textSecondary),
                ),
                TextButton(onPressed: _signOut, child: const Text('Sign out')),
              ],
            ),
            const SizedBox(height: AppSpacing.l),
            Wrap(
              spacing: AppSpacing.m,
              runSpacing: AppSpacing.m,
              children: [
                _StatTile('Page views', current.views, previous.views, FontAwesomeIcons.eye.data),
                _StatTile('Unique visitors', current.uniques, previous.uniques, FontAwesomeIcons.userGroup.data),
                _StatTile('Resume clicks', current.resumeClicks, previous.resumeClicks, FontAwesomeIcons.fileArrowDown.data),
                _StatTile('Contact leads', current.contactSubmissions, previous.contactSubmissions, FontAwesomeIcons.envelope.data),
              ],
            ),
            const SizedBox(height: AppSpacing.l),
            _Card(
              title: 'Messages',
              child: StreamBuilder<List<ContactMessage>>(
                stream: _messages,
                builder: (context, m) => m.hasError
                    ? Text('Could not load messages: ${m.error}', style: const TextStyle(color: AppColors.pink))
                    : MessageList(messages: m.data),
              ),
            ),
            const SizedBox(height: AppSpacing.m),
            StreamBuilder<List<CompanyLink>>(
              stream: _links,
              builder: (context, links) {
                final byCode = {for (final l in links.data ?? const <CompanyLink>[]) l.code: l};
                return Column(children: [
                  _Card(
                    title: 'Recent visits',
                    child: StreamBuilder<List<Visit>>(
                      stream: _visits,
                      builder: (context, v) => v.hasError
                          ? Text('Could not load visits: ${v.error}', style: const TextStyle(color: AppColors.pink))
                          : VisitList(visits: v.data, links: byCode),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.m),
                  _Card(
                    title: 'Links for companies and people',
                    child: links.hasError
                        ? Text('Could not load links: ${links.error}', style: const TextStyle(color: AppColors.pink))
                        : CompanyLinksPanel(links: links.data, onAdd: _service!.addLink, onRemove: _service!.removeLink),
                  ),
                ]);
              },
            ),
            const SizedBox(height: AppSpacing.m),
            _Card(
              title: 'Daily views · uniques',
              child: _TrendChart(current.days),
            ),
            const SizedBox(height: AppSpacing.m),
            LayoutBuilder(
              builder: (context, c) {
                final two = c.maxWidth > 720;
                final ref = _Card(title: 'Top referrers', child: _RankList(current.topReferrers));
                final sec = _Card(title: 'Sections viewed', child: _RankList(current.topSections));
                return two
                    ? Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Expanded(child: ref),
                        const SizedBox(width: AppSpacing.m),
                        Expanded(child: sec),
                      ])
                    : Column(children: [ref, const SizedBox(height: AppSpacing.m), sec]);
              },
            ),
            const SizedBox(height: AppSpacing.l),
            const Text(
              'Counted first-party in Firestore (stats/<day>, IST days). Uniques = one per browser per day via '
              'localStorage. Visits from a browser that opened this page are not counted.',
              style: TextStyle(color: AppColors.textMuted, fontSize: 12.5),
            ),
            const SizedBox(height: AppSpacing.l),
          ],
          ),
        );
      },
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile(this.label, this.value, this.previous, this.icon);
  final String label;
  final int value, previous;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final d = StatsSummary.delta(value, previous);
    final up = value >= previous;
    return SizedBox(
      width: 228,
      child: HoverCard(
        lift: 2,
        padding: const EdgeInsets.all(AppSpacing.m),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [
              Icon(icon, size: 14, color: AppColors.primary),
              const SizedBox(width: AppSpacing.s),
              Expanded(
                child: Text(
                  label.toUpperCase(),
                  softWrap: false,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: AppColors.textMuted, fontSize: 11, letterSpacing: 1.2),
                ),
              ),
            ]),
            const SizedBox(height: AppSpacing.s),
            Text('$value', style: const TextStyle(fontSize: 30, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
            Text(
              d == null ? 'no previous data' : '$d vs previous period',
              style: TextStyle(fontSize: 12, color: d == null ? AppColors.textMuted : (up ? AppColors.success : AppColors.pink)),
            ),
          ],
        ),
      ),
    );
  }
}

class _Card extends StatelessWidget {
  const _Card({required this.title, required this.child});
  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) => HoverCard(
        lift: 0,
        padding: const EdgeInsets.all(AppSpacing.l),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: AppSpacing.m),
            child,
          ],
        ),
      );
}

/// Simple bar chart: one column per day, views in primary, uniques overlaid.
class _TrendChart extends StatelessWidget {
  const _TrendChart(this.days);
  final List<DayStats> days;

  @override
  Widget build(BuildContext context) {
    final max = days.fold(1, (m, d) => d.views > m ? d.views : m);
    final dense = days.length > 10;
    return SizedBox(
      height: 160,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          for (final d in days)
            Expanded(
              child: Tooltip(
                message: '${d.day}\n${d.views} views · ${d.uniques} unique',
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: dense ? 1.5 : 6),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Expanded(
                        child: Stack(
                          alignment: Alignment.bottomCenter,
                          children: [
                            _bar(d.views / max, AppColors.primary.withValues(alpha: .35)),
                            _bar(d.uniques / max, AppColors.primary),
                          ],
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        dense ? d.day.substring(8) : d.day.substring(5),
                        style: const TextStyle(color: AppColors.textMuted, fontSize: 10),
                        overflow: TextOverflow.clip,
                        softWrap: false,
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _bar(double frac, Color color) => FractionallySizedBox(
        heightFactor: frac.clamp(0.02, 1.0),
        widthFactor: 1,
        child: Container(
          decoration: BoxDecoration(color: color, borderRadius: const BorderRadius.vertical(top: Radius.circular(4))),
        ),
      );
}

class _RankList extends StatelessWidget {
  const _RankList(this.entries);
  final List<MapEntry<String, int>> entries;

  @override
  Widget build(BuildContext context) {
    if (entries.isEmpty) return const Text('none yet', style: TextStyle(color: AppColors.textMuted));
    final top = entries.take(8).toList();
    final max = top.first.value;
    return Column(
      children: [
        for (final e in top)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.s),
            child: Row(
              children: [
                Expanded(
                  flex: 2,
                  child: Text(e.key, overflow: TextOverflow.ellipsis, style: const TextStyle(color: AppColors.textSecondary)),
                ),
                Expanded(
                  flex: 3,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: max == 0 ? 0 : e.value / max,
                      minHeight: 8,
                      backgroundColor: AppColors.surfaceElevated,
                      color: AppColors.accent,
                    ),
                  ),
                ),
                SizedBox(
                  width: 48,
                  child: Text('${e.value}',
                      textAlign: TextAlign.right,
                      style: const TextStyle(fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
