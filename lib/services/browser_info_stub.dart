/// Non-web fallback for [BrowserInfo]: used by `flutter test` on the VM and
/// by any future mobile build. Everything is a harmless no-op.
class BrowserInfo {
  BrowserInfo._();

  static String get pageUrl => '';
  static String get userAgent => 'non-web';
  static String get referrer => '';
  static String get timeZone => '';

  static String? storageGet(String key) => _memory[key];
  static void storageSet(String key, String value) => _memory[key] = value;

  static final Map<String, String> _memory = {};
}
