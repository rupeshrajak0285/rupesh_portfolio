import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

import 'firebase_options.dart';

/// Thin wrapper around Firebase so the rest of the app never touches SDK
/// types directly. Degrades gracefully when Firebase is not configured.
class FirebaseService {
  FirebaseService._();
  static final FirebaseService instance = FirebaseService._();

  bool _ready = false;
  bool get isReady => _ready;

  FirebaseAnalytics? _analytics;

  Future<void> init() async {
    if (!DefaultFirebaseOptions.isConfigured) {
      debugPrint('[Firebase] Not configured. Running in offline mode.');
      return;
    }
    try {
      await Firebase.initializeApp(options: DefaultFirebaseOptions.web);
      _analytics = FirebaseAnalytics.instance;
      _ready = true;
      await logEvent('portfolio_open');
    } catch (e, st) {
      debugPrint('[Firebase] init failed: $e\n$st');
    }
  }

  Future<void> logEvent(String name, [Map<String, Object>? params]) async {
    if (!_ready) return;
    try {
      await _analytics?.logEvent(name: name, parameters: params);
    } catch (_) {}
  }

  /// Stores a contact-form submission in `messages` (backup copy of the
  /// e-mail alert). Adds the server timestamp; returns false when offline or
  /// when the security rules reject the document.
  Future<bool> saveMessage(Map<String, Object?> data) async {
    if (!_ready) return false;
    try {
      await FirebaseFirestore.instance.collection('messages').add({
        ...data,
        'createdAt': FieldValue.serverTimestamp(),
      });
      return true;
    } catch (e) {
      debugPrint('[Firebase] saveMessage failed: $e');
      return false;
    }
  }

  /// Reads the daily counter documents for the given ids (`2026-12-12`, …),
  /// in the same order; missing days come back as `null`.
  Future<List<Map<String, dynamic>?>> fetchStats(List<String> dayIds) async {
    if (!_ready || dayIds.isEmpty) return List.filled(dayIds.length, null);
    final col = FirebaseFirestore.instance.collection('stats');
    final snaps = await Future.wait(dayIds.map((d) => col.doc(d).get()));
    return [for (final s in snaps) s.exists ? s.data() : null];
  }
}
