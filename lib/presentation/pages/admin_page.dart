import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../data/models/day_stats.dart';
import '../../services/firebase_service.dart';
import '../../services/visitor_stats.dart';
import '../widgets/buttons.dart';
import '../widgets/hover_card.dart';

/// Private visitor dashboard at `/admin`.
///
/// Guarded by a passphrase baked in at build time:
/// `--dart-define=ADMIN_PASSPHRASE=…`. Without it the route shows a
/// "not enabled" notice. This is a convenience gate, not security: the
/// counters it shows are readable through the Firestore rules anyway, and
/// contain no personal data (no IPs, no messages).
class AdminPage extends StatefulWidget {
  const AdminPage({super.key, this.passphrase = buildPassphrase, this.loadStats});

  static const String buildPassphrase = String.fromEnvironment('ADMIN_PASSPHRASE');
  static bool get isEnabled => buildPassphrase.isNotEmpty;

  /// Defaults to the build-time passphrase; tests pass their own.
  final String passphrase;

  /// Stats source, defaults to [VisitorStats.fetchRecent]; tests inject data.
  final Future<List<DayStats>> Function(int days)? loadStats;

  @override
  State<AdminPage> createState() => _AdminPageState();
}

class _AdminPageState extends State<AdminPage> {
  final _input = TextEditingController();
  bool _unlocked = false;
  bool _wrong = false;
  int _range = 7;
  Future<List<DayStats>>? _future;

  @override
  void dispose() {
    _input.dispose();
    super.dispose();
  }

  void _unlock() {
    if (_input.text == widget.passphrase) {
      setState(() {
        _unlocked = true;
        _wrong = false;
        _load();
      });
    } else {
      setState(() => _wrong = true);
    }
  }

  // Always load 2× the range so the deltas compare against the previous period.
  void _load() => _future = (widget.loadStats ?? VisitorStats.instance.fetchRecent)(_range * 2);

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
              child: widget.passphrase.isEmpty
                  ? _notice('Admin page is not enabled on this build.',
                      'Build with --dart-define=ADMIN_PASSPHRASE=… to turn it on.')
                  : !_unlocked
                      ? _gate(context)
                      : !FirebaseService.instance.isReady && widget.loadStats == null
                          ? _notice('Firebase is not configured.',
                              'Fill lib/services/firebase_options.dart (see docs/email_alerts_setup.md).')
                          : _dashboard(context),
            ),
          ),
        ),
      ),
    );
  }

  Widget _notice(String title, String body) => Center(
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
            ],
          ),
        ),
      );

  Widget _gate(BuildContext context) => Center(
        child: HoverCard(
          lift: 0,
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 380),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text('Visitor stats', style: Theme.of(context).textTheme.headlineMedium),
                const SizedBox(height: AppSpacing.s),
                const Text('Private page. Enter the passphrase to continue.',
                    style: TextStyle(color: AppColors.textSecondary)),
                const SizedBox(height: AppSpacing.l),
                TextField(
                  controller: _input,
                  obscureText: true,
                  autofocus: true,
                  onSubmitted: (_) => _unlock(),
                  style: const TextStyle(color: AppColors.textPrimary),
                  decoration: InputDecoration(
                    hintText: 'Passphrase',
                    errorText: _wrong ? 'Wrong passphrase' : null,
                  ),
                ),
                const SizedBox(height: AppSpacing.m),
                PrimaryButton(label: 'Unlock', icon: FontAwesomeIcons.unlock.data, onPressed: _unlock),
              ],
            ),
          ),
        ),
      );

  Widget _dashboard(BuildContext context) {
    return FutureBuilder<List<DayStats>>(
      future: _future,
      builder: (context, snap) {
        if (snap.hasError) {
          return _notice('Could not load stats.', '${snap.error}');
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

        return ListView(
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
              'localStorage. Contact messages themselves are in the Firebase console → Firestore → messages.',
              style: TextStyle(color: AppColors.textMuted, fontSize: 12.5),
            ),
            const SizedBox(height: AppSpacing.l),
          ],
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
