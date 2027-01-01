import '../../core/utils/linkedin_url.dart';

/// One `visits/{id}` document: somebody opened the portfolio or the résumé.
class Visit {
  const Visit({
    required this.event,
    this.at,
    this.source = '',
    this.device = '',
    this.zone = '',
    this.link,
    this.returning = false,
    this.name = '',
    this.linkedin,
  });

  factory Visit.fromMap(Map<String, dynamic> m, DateTime? at) {
    String str(String k) => m[k] is String ? m[k] as String : '';
    return Visit(
      event: str('event'),
      at: at,
      source: str('source'),
      device: str('device'),
      zone: str('zone'),
      link: m['link'] is String ? m['link'] as String : null,
      returning: m['returning'] == true,
      name: str('name'),
      linkedin: LinkedInUrl.stored(m['linkedin']),
    );
  }

  /// `portfolio`, `resume` or `intro` (the visitor said who they are).
  final String event;
  final DateTime? at;

  /// Referrer key (`linkedin_com`, `(direct)`), device (`Mobile · Chrome`),
  /// browser time zone (`Asia/Kolkata`).
  final String source, device, zone;

  /// Code of the company link used, if any.
  final String? link;
  final bool returning;

  /// As typed by the visitor, `intro` only.
  final String name;
  final String? linkedin;
}
