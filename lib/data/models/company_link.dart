import '../../core/utils/linkedin_url.dart';

/// A tracking link made for one company or person, with its counters (`links/{code}`).
class CompanyLink {
  const CompanyLink({
    required this.name,
    required this.code,
    this.linkedin,
    this.resumeOpens = 0,
    this.portfolioViews = 0,
    this.days = const {},
  });

  factory CompanyLink.fromMap(String code, Map<String, dynamic> m) {
    int num_(Object? v) => v is num ? v.toInt() : 0;
    final days = m['days'];
    return CompanyLink(
      name: m['name'] is String ? m['name'] as String : code,
      code: code,
      linkedin: LinkedInUrl.stored(m['linkedin']),
      resumeOpens: num_(m['resumeOpens']),
      portfolioViews: num_(m['portfolioViews']),
      days: days is Map ? {for (final e in days.entries) e.key.toString(): num_(e.value)} : const {},
    );
  }

  final String name, code;

  /// Profile of the person the link was made for, if given.
  final String? linkedin;
  final int resumeOpens, portfolioViews;

  /// Opens per IST day (`2026-12-25` → 2), résumé and portfolio together.
  final Map<String, int> days;

  bool get isUnopened => resumeOpens == 0 && portfolioViews == 0;
  String? get lastDay => days.isEmpty ? null : days.keys.reduce((a, b) => a.compareTo(b) > 0 ? a : b);
}
