import 'dart:js_interop';

import 'package:web/web.dart' as web;

@JS('Intl.DateTimeFormat')
extension type _DateTimeFormat._(JSObject _) implements JSObject {
  external _DateTimeFormat();
  external _Resolved resolvedOptions();
}

extension type _Resolved._(JSObject _) implements JSObject {
  external String? get timeZone;
}

/// Web implementation of [BrowserInfo] on top of `package:web`.
class BrowserInfo {
  BrowserInfo._();

  static String get pageUrl => web.window.location.href;
  static String get userAgent => web.window.navigator.userAgent;
  static String get referrer => web.document.referrer;
  static String get timeZone => _DateTimeFormat().resolvedOptions().timeZone ?? '';

  /// localStorage can throw (Safari private mode, disabled storage); callers
  /// must treat `null` as "unknown", never as "first visit".
  static String? storageGet(String key) {
    try {
      return web.window.localStorage.getItem(key);
    } catch (_) {
      return null;
    }
  }

  static void storageSet(String key, String value) {
    try {
      web.window.localStorage.setItem(key, value);
    } catch (_) {}
  }
}
