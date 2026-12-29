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
    );
  }

  /// `portfolio` or `resume`.
  final String event;
  final DateTime? at;

  /// Referrer key (`linkedin_com`, `(direct)`), device (`Mobile · Chrome`),
  /// browser time zone (`Asia/Kolkata`).
  final String source, device, zone;

  /// Code of the company link used, if any.
  final String? link;
  final bool returning;
}
