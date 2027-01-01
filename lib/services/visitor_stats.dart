import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';

import 'browser_info.dart';
import 'company_links.dart';
import 'firebase_service.dart';

/// Lightweight first-party visitor counter.
///
/// Analytics data cannot be read back from Firestore or Cloud Functions, so the
/// weekly report (see `functions/index.js`) is built from one document per day:
///
/// ```text
/// stats/2026-12-12 {
///   views: 42, uniques: 17, resumeClicks: 3, contactSubmissions: 1,
///   referrers: { 'linkedin_com': 9, '(direct)': 30 },
///   sections:  { about: 20, projects: 15, contact: 6 },
///   day: '2026-12-12', updatedAt: <server time>
/// }
/// ```
///
/// Days are cut at midnight IST so they line up with the report. "Unique" is
/// approximated with a per-day flag in localStorage: no cookies, no
/// fingerprinting, and it degrades to counting every load when storage is
/// blocked (we then skip the unique increment rather than over-count).
class VisitorStats {
  VisitorStats._();
  static final VisitorStats instance = VisitorStats._();

  static const Duration _ist = Duration(hours: 5, minutes: 30);
  final Set<String> _sectionsThisSession = {};
  bool _pageViewSent = false;

  /// Today's document id, e.g. `2026-12-12`, in Indian Standard Time.
  static String dayId([DateTime? now]) {
    final d = (now ?? DateTime.now()).toUtc().add(_ist);
    String two(int n) => n.toString().padLeft(2, '0');
    return '${d.year}-${two(d.month)}-${two(d.day)}';
  }

  /// The last [count] day ids ending today (IST), oldest first.
  static List<String> lastDayIds(int count, {DateTime? now}) {
    final today = (now ?? DateTime.now()).toUtc().add(_ist);
    return [
      for (var i = count - 1; i >= 0; i--) dayId(DateTime.utc(today.year, today.month, today.day - i).subtract(_ist)),
    ];
  }

  /// Set in the browser where the owner opened `/admin`: their own visits are
  /// not counted. web/cv/index.html checks the same key.
  static const String ownerKey = 'rp_owner';
  static bool get isOwner => BrowserInfo.storageGet(ownerKey) != null;

  /// One line in the visit log: when, from where, on what kind of device.
  /// No name, e-mail or IP address.
  Future<void> logVisit(String event, {bool returning = false}) async {
    await FirebaseService.instance.ready;
    if (isOwner || !FirebaseService.instance.isReady) return;
    final link = CompanyLinks.visitCode;
    await Future.wait([
      FirebaseService.instance.addVisit(_visit(event, returning)),
      if (link != null)
        FirebaseService.instance.bumpLink(link, event == 'resume' ? 'resumeOpens' : 'portfolioViews', dayId()),
    ]);
  }

  /// A visitor who chose to say who they are (see `IntroCard`).
  Future<bool> sendIntro(String name, String? linkedin) => FirebaseService.instance.addVisit({
        ..._visit('intro', _returning),
        'name': name,
        if (linkedin != null) 'linkedin': linkedin,
      });

  static Map<String, Object> _visit(String event, bool returning) {
    final link = CompanyLinks.visitCode;
    final zone = BrowserInfo.timeZone;
    return {
      'event': event,
      'source': referrerKey(BrowserInfo.referrer),
      'device': deviceLabel(BrowserInfo.userAgent),
      'zone': zone.length > 60 ? '' : zone,
      'returning': returning,
      if (link != null) 'link': link,
    };
  }

  /// `Mobile · Chrome` from a user-agent string; web/cv/index.html does the same.
  static String deviceLabel(String ua) {
    final kind = RegExp('iPad|Tablet').hasMatch(ua)
        ? 'Tablet'
        : RegExp('Mobi|Android|iPhone').hasMatch(ua)
            ? 'Mobile'
            : 'Desktop';
    final browser = ua.contains('Edg')
        ? 'Edge'
        : RegExp('Firefox|FxiOS').hasMatch(ua)
            ? 'Firefox'
            : RegExp('Chrome|CriOS').hasMatch(ua)
                ? 'Chrome'
                : ua.contains('Safari')
                    ? 'Safari'
                    : 'Other';
    return '$kind · $browser';
  }

  DocumentReference<Map<String, dynamic>> get _today =>
      FirebaseFirestore.instance.collection('stats').doc(dayId());

  /// Call once per page load, after Firebase is ready. Fire-and-forget.
  Future<void> recordPageView() async {
    if (_pageViewSent) return;
    _pageViewSent = true;
    await FirebaseService.instance.ready;
    if (!FirebaseService.instance.isReady) return;

    final day = dayId();
    final seenKey = 'rp_seen_$day';
    final seen = BrowserInfo.storageGet(seenKey);
    final isUnique = seen == null && _storageWorks(seenKey);

    final data = <String, dynamic>{
      'day': day,
      'views': FieldValue.increment(1),
      if (isUnique) 'uniques': FieldValue.increment(1),
      'referrers': {referrerKey(BrowserInfo.referrer): FieldValue.increment(1)},
      'updatedAt': FieldValue.serverTimestamp(),
    };
    await Future.wait([_merge(data), logVisit('portfolio', returning: _returning)]);
  }

  /// Counts a section as viewed at most once per session (home is implied).
  Future<void> recordSection(String section) async {
    if (section == 'home' || !_sectionsThisSession.add(section)) return;
    await FirebaseService.instance.ready;
    if (!FirebaseService.instance.isReady) return;
    await _merge({
      'day': dayId(),
      'sections': {section: FieldValue.increment(1)},
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> recordResumeClick() => Future.wait([_bump('resumeClicks'), logVisit('resume', returning: _returning)]);

  Future<void> recordContactSubmission() => _bump('contactSubmissions');

  Future<void> _bump(String field) async {
    await FirebaseService.instance.ready;
    if (!FirebaseService.instance.isReady) return;
    await _merge({
      'day': dayId(),
      field: FieldValue.increment(1),
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> _merge(Map<String, dynamic> data) async {
    if (isOwner) return;
    try {
      await _today.set(data, SetOptions(merge: true));
    } catch (e) {
      debugPrint('[Stats] write failed: $e');
    }
  }

  /// Whether this browser had opened the site before this page load.
  late final bool _returning = () {
    const key = 'rp_visited';
    final before = BrowserInfo.storageGet(key) != null;
    BrowserInfo.storageSet(key, '1');
    return before;
  }();

  /// Writes the flag and reports whether it stuck; a blocked localStorage
  /// returns false so we never count the same browser as unique twice.
  bool _storageWorks(String key) {
    BrowserInfo.storageSet(key, '1');
    return BrowserInfo.storageGet(key) == '1';
  }

  /// Referrer host as a Firestore-safe map key: `https://www.linkedin.com/x`
  /// becomes `linkedin_com`; an empty referrer is `(direct)`.
  static String referrerKey(String referrer) {
    if (referrer.isEmpty) return '(direct)';
    final host = Uri.tryParse(referrer)?.host ?? '';
    if (host.isEmpty) return '(unknown)';
    final own = BrowserInfo.pageUrl.isEmpty ? '' : (Uri.tryParse(BrowserInfo.pageUrl)?.host ?? '');
    if (own.isNotEmpty && host == own) return '(internal)';
    final cleaned = host.replaceFirst(RegExp(r'^(www|m|l|lm)\.'), '').replaceAll(RegExp(r'[^a-zA-Z0-9-]'), '_');
    return cleaned.length > 60 ? cleaned.substring(0, 60) : cleaned;
  }
}
