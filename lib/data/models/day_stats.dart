/// One `stats/{yyyy-mm-dd}` document, as written by `VisitorStats`.
class DayStats {
  const DayStats({
    required this.day,
    this.views = 0,
    this.uniques = 0,
    this.resumeClicks = 0,
    this.contactSubmissions = 0,
    this.referrers = const {},
    this.sections = const {},
  });

  factory DayStats.fromMap(String day, Map<String, dynamic>? m) {
    if (m == null) return DayStats(day: day);
    int num_(Object? v) => v is num ? v.toInt() : 0;
    Map<String, int> map_(Object? v) =>
        v is Map ? {for (final e in v.entries) e.key.toString(): num_(e.value)} : const {};
    return DayStats(
      day: day,
      views: num_(m['views']),
      uniques: num_(m['uniques']),
      resumeClicks: num_(m['resumeClicks']),
      contactSubmissions: num_(m['contactSubmissions']),
      referrers: map_(m['referrers']),
      sections: map_(m['sections']),
    );
  }

  final String day;
  final int views, uniques, resumeClicks, contactSubmissions;
  final Map<String, int> referrers, sections;

  bool get isEmpty => views == 0 && uniques == 0 && resumeClicks == 0 && contactSubmissions == 0;
}

/// Totals and rankings over a list of days.
class StatsSummary {
  StatsSummary(this.days)
      : views = days.fold(0, (a, d) => a + d.views),
        uniques = days.fold(0, (a, d) => a + d.uniques),
        resumeClicks = days.fold(0, (a, d) => a + d.resumeClicks),
        contactSubmissions = days.fold(0, (a, d) => a + d.contactSubmissions),
        topReferrers = _rank(days.map((d) => d.referrers)),
        topSections = _rank(days.map((d) => d.sections));

  final List<DayStats> days;
  final int views, uniques, resumeClicks, contactSubmissions;
  final List<MapEntry<String, int>> topReferrers, topSections;

  static List<MapEntry<String, int>> _rank(Iterable<Map<String, int>> maps) {
    final sum = <String, int>{};
    for (final m in maps) {
      for (final e in m.entries) {
        sum[e.key] = (sum[e.key] ?? 0) + e.value;
      }
    }
    return sum.entries.toList()..sort((a, b) => b.value.compareTo(a.value));
  }

  /// `+20%` / `-50%`, or null when the previous period had nothing.
  static String? delta(int current, int previous) {
    if (previous == 0) return null;
    final pct = ((current - previous) / previous * 100).round();
    return '${pct >= 0 ? '+' : ''}$pct%';
  }
}
