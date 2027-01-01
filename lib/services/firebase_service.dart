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

  /// Completes once [init] has finished, successfully or not.
  Future<void> get ready => _init ?? Future.value();
  Future<void>? _init;

  Future<void> init() => _init ??= _start();

  Future<void> _start() async {
    if (!DefaultFirebaseOptions.isConfigured) {
      debugPrint('[Firebase] Not configured. Running in offline mode.');
      return;
    }
    try {
      await Firebase.initializeApp(options: DefaultFirebaseOptions.web);
      _analytics = FirebaseAnalytics.instance;
      _ready = true;
    } catch (e, st) {
      debugPrint('[Firebase] init failed: $e\n$st');
    }
  }

  Future<void> logEvent(String name, [Map<String, Object>? params]) async {
    await ready;
    if (!_ready) return;
    try {
      await _analytics?.logEvent(name: name, parameters: params);
    } catch (_) {}
  }

  /// Stores a contact-form submission in `messages` (backup copy of the
  /// e-mail alert). Adds the server timestamp; returns false when offline or
  /// when the security rules reject the document.
  Future<bool> saveMessage(Map<String, Object?> data) async {
    await ready;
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

  /// Adds one open to `links/{code}` (see `CompanyLinks`).
  Future<void> bumpLink(String code, String field, String day) async {
    if (!_ready) return;
    try {
      await FirebaseFirestore.instance.collection('links').doc(code).update({
        field: FieldValue.increment(1),
        'days.$day': FieldValue.increment(1),
        'updatedAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      debugPrint('[Links] write failed: $e');
    }
  }

  /// Adds one line to the visit log (see `VisitorStats.logVisit`).
  Future<bool> addVisit(Map<String, Object> visit) async {
    if (!_ready) return false;
    try {
      await FirebaseFirestore.instance.collection('visits').add({...visit, 'at': FieldValue.serverTimestamp()});
      return true;
    } catch (e) {
      debugPrint('[Visits] write failed: $e');
      return false;
    }
  }
}
