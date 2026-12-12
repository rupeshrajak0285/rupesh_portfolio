import 'package:flutter/foundation.dart';

import 'browser_info.dart';
import 'emailjs_service.dart';
import 'firebase_service.dart';
import 'visitor_stats.dart';

/// Outcome of a contact-form submission.
enum SendResult {
  /// Delivered: e-mail alert sent and/or a copy stored in Firestore.
  sent,

  /// Neither EmailJS nor Firebase is configured on this build.
  offline,

  /// Both the e-mail and the Firestore backup failed.
  failed,

  /// Local rate limit hit (too many submissions from this browser).
  throttled,
}

/// One submission from the visitor's point of view.
class Lead {
  const Lead({
    required this.name,
    required this.email,
    required this.subject,
    required this.message,
    this.company = '',
    this.source = 'contact_form',
  });

  final String name, email, subject, message, company;

  /// Which form / CTA it came from: `contact_form`, `hire_cta`, …
  final String source;
}

/// Orchestrates a lead: EmailJS alert first (that is what reaches the inbox),
/// Firestore `messages` as the durable backup copy, plus the daily counter.
class ContactService {
  ContactService._();
  static final ContactService instance = ContactService._();

  static bool get isConfigured => EmailJsService.isConfigured || FirebaseService.instance.isReady;

  // Client-side throttle: at most one message a minute and five an hour per
  // browser. Firestore rules are the real guard; this keeps double-clicks and
  // bored scripts off the inbox.
  static const _rateKey = 'rp_contact_times';
  static const _minGap = Duration(minutes: 1);
  static const _hourlyCap = 5;

  /// [honeypot] is the hidden anti-bot field: a filled value is dropped but
  /// reported as [SendResult.sent] so bots learn nothing.
  Future<SendResult> submit(Lead lead, {String honeypot = ''}) async {
    if (!isConfigured) return SendResult.offline;
    if (honeypot.trim().isNotEmpty) {
      debugPrint('[Contact] honeypot filled, dropping submission');
      return SendResult.sent;
    }
    if (_isThrottled()) return SendResult.throttled;

    final now = DateTime.now().toUtc();
    final pageUrl = _clip(BrowserInfo.pageUrl, 500);
    final referrer = _clip(BrowserInfo.referrer, 500);
    final userAgent = _clip(BrowserInfo.userAgent, 400);

    final emailed = await EmailJsService.instance.send({
      'from_name': lead.name.trim(),
      'from_email': lead.email.trim(),
      'company': lead.company.trim().isEmpty ? '—' : lead.company.trim(),
      'subject': lead.subject.trim(),
      'message': lead.message.trim(),
      'source': lead.source,
      'timestamp': _ist(now),
      'page_url': pageUrl.isEmpty ? '—' : pageUrl,
      'referrer': referrer.isEmpty ? '(direct)' : referrer,
      'user_agent': userAgent,
    });

    final stored = await FirebaseService.instance.saveMessage({
      'name': lead.name.trim(),
      'email': lead.email.trim(),
      'subject': lead.subject.trim(),
      'message': lead.message.trim(),
      'company': lead.company.trim(),
      'source': lead.source,
      'pageUrl': pageUrl,
      'referrer': referrer,
      'userAgent': userAgent,
      'clientTime': now.toIso8601String(),
      'emailed': emailed,
    });

    if (!emailed && !stored) return SendResult.failed;

    _rememberSubmit();
    VisitorStats.instance.recordContactSubmission();
    FirebaseService.instance.logEvent('contact_submitted', {
      'source': lead.source,
      'emailed': emailed.toString(),
      'stored': stored.toString(),
    });
    if (!emailed) FirebaseService.instance.logEvent('contact_email_failed', {'source': lead.source});
    return SendResult.sent;
  }

  bool _isThrottled() {
    final now = DateTime.now().millisecondsSinceEpoch;
    final recent = _recentSubmits(now);
    if (recent.isEmpty) return false;
    if (now - recent.last < _minGap.inMilliseconds) return true;
    return recent.length >= _hourlyCap;
  }

  List<int> _recentSubmits(int now) {
    final raw = BrowserInfo.storageGet(_rateKey) ?? '';
    return raw
        .split(',')
        .map(int.tryParse)
        .whereType<int>()
        .where((t) => now - t < const Duration(hours: 1).inMilliseconds)
        .toList()
      ..sort();
  }

  void _rememberSubmit() {
    final now = DateTime.now().millisecondsSinceEpoch;
    final list = _recentSubmits(now)..add(now);
    BrowserInfo.storageSet(_rateKey, list.join(','));
  }

  static String _clip(String s, int max) => s.length <= max ? s : s.substring(0, max);

  /// `2026-12-12 14:05 IST`
  static String _ist(DateTime utc) {
    final d = utc.add(const Duration(hours: 5, minutes: 30));
    String two(int n) => n.toString().padLeft(2, '0');
    return '${d.year}-${two(d.month)}-${two(d.day)} ${two(d.hour)}:${two(d.minute)} IST';
  }
}
