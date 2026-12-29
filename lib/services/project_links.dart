import '../data/models/models.dart';
import 'company_links.dart';

/// Shareable case-study links: `/?project=chivalry-crm`.
class ProjectLinks {
  ProjectLinks._();

  /// Read before the router touches the URL (see main.dart).
  static String? pending = slugFrom(Uri.base);

  static String slug(Project p) =>
      p.title.toLowerCase().replaceAll(RegExp('[^a-z0-9]+'), '-').replaceAll(RegExp(r'^-+|-+$'), '');

  static String urlFor(Project p) => '${CompanyLinks.siteUrl}?project=${slug(p)}';

  static String? slugFrom(Uri uri) {
    try {
      return uri.queryParameters['project'];
    } on FormatException {
      return null;
    }
  }

  /// The linked project, once: coming back to the home page must not reopen it.
  static Project? takeFrom(List<Project> projects) {
    final wanted = pending;
    pending = null;
    if (wanted == null) return null;
    for (final p in projects) {
      if (slug(p) == wanted) return p;
    }
    return null;
  }
}
