import 'dart:math';

import '../data/models/company_link.dart';

/// Per-company tracking links (`…/cv/?c=tcs-4f9k2q`), created on `/admin`.
///
/// `cv/` (web/cv/index.html) counts an open and forwards to the résumé PDF;
/// `/?c=…` counts a portfolio visit. Only the owner can create or read links;
/// visitors can only add one to the counters of a link that exists.
class CompanyLinks {
  CompanyLinks._();

  static const String siteUrl = 'https://rupeshrajak0285.github.io/rupesh_portfolio/';

  /// Keep in step with firestore.rules and web/cv/index.html.
  static final RegExp codePattern = RegExp(r'^[a-z0-9][a-z0-9-]{0,39}-[a-z0-9]{6}$');

  static const String _alphabet = 'abcdefghijkmnpqrstuvwxyz23456789';

  /// The code this page was opened with, read before the router touches the URL.
  static final String? visitCode = codeFrom(Uri.base.toString());

  static String resumeUrl(String code) => '${siteUrl}cv/?c=$code';
  static String portfolioUrl(String code) => '$siteUrl?c=$code';

  static CompanyLink create(String company, {String? linkedin, Random? random}) {
    final rnd = random ?? Random.secure();
    var slug = company.toLowerCase().replaceAll(RegExp('[^a-z0-9]+'), '-').replaceAll(RegExp(r'^-+|-+$'), '');
    if (slug.length > 40) slug = slug.substring(0, 40).replaceAll(RegExp(r'-+$'), '');
    if (slug.isEmpty) slug = 'company';
    final suffix = [for (var i = 0; i < 6; i++) _alphabet[rnd.nextInt(_alphabet.length)]].join();
    return CompanyLink(name: company.trim(), code: '$slug-$suffix', linkedin: linkedin);
  }

  /// The valid code in a tracking URL, or null.
  static String? codeFrom(String url) {
    try {
      final code = Uri.tryParse(url.trim())?.queryParameters['c'];
      return code != null && codePattern.hasMatch(code) ? code : null;
    } on FormatException {
      return null;
    }
  }
}
