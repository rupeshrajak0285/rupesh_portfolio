/// LinkedIn profile links typed by visitors and by the owner.
class LinkedInUrl {
  LinkedInUrl._();

  /// What is stored and opened. Keep in step with firestore.rules.
  static final RegExp pattern = RegExp(r'^https://www\.linkedin\.com/in/[A-Za-z0-9_%.~-]{1,200}$');

  static final _typed = RegExp(r'^(?:https?://)?(?:[a-z]{1,3}\.)?linkedin\.com/in/([^/?#\s]+)', caseSensitive: false);

  /// `linkedin.com/in/asha?x=1` → `https://www.linkedin.com/in/asha`; null if
  /// it is not a profile link.
  static String? normalize(String input) {
    final slug = _typed.firstMatch(input.trim())?.group(1);
    if (slug == null) return null;
    try {
      // decodeComponent rejects raw non-ASCII, as in a pasted Hindi name.
      final plain = slug.contains('%') ? Uri.decodeComponent(slug) : slug;
      final url = 'https://www.linkedin.com/in/${Uri.encodeComponent(plain)}';
      return pattern.hasMatch(url) ? url : null;
    } on ArgumentError {
      return null;
    } on FormatException {
      return null;
    }
  }

  /// A stored value, or null when it is missing or not a profile link.
  static String? stored(Object? v) => v is String && pattern.hasMatch(v) ? v : null;

  /// Form validator for an optional field.
  static String? validate(String? v) =>
      (v ?? '').trim().isEmpty || normalize(v!) != null ? null : 'Use a link like linkedin.com/in/name';
}
