import 'package:flutter/material.dart';

class SocialLink {
  const SocialLink({required this.label, required this.url, required this.icon});
  final String label;
  final String url;
  final IconData icon;
}

class SkillGroup {
  const SkillGroup({
    required this.title,
    required this.icon,
    required this.skills,
    required this.color,
  });
  final String title;
  final IconData icon;
  final List<String> skills;
  final Color color;
}

class Experience {
  const Experience({
    required this.role,
    required this.company,
    required this.period,
    required this.location,
    required this.highlights,
    required this.tech,
    this.logo,
    this.companyUrl,
    this.tagline,
    this.products = const [],
    this.isCurrent = false,
  });
  final String role;
  final String company;
  final String period;
  final String location;
  final List<String> highlights;
  final List<String> tech;
  final String? logo;
  final String? companyUrl;
  /// One line on what the company does (shown under its name).
  final String? tagline;
  /// Apps / products shipped in this role (shown as chips).
  final List<String> products;
  final bool isCurrent;
}

enum ProjectPlatform { android, ios, web, package, api }

class Project {
  const Project({
    required this.title,
    required this.category,
    required this.tagline,
    required this.description,
    required this.features,
    required this.tech,
    required this.platforms,
    required this.accent,
    this.image,
    this.icon,
    this.screenshots = const [],
    this.screenshotNote,
    this.inProgress = false,
    this.playStoreUrl,
    this.appStoreUrl,
    this.webUrl,
    this.pubDevUrl,
    this.githubUrl,
    this.odooUrl,
    this.videoUrl,
    this.videoTitle,
    this.featured = false,
    this.problem,
    this.solution,
    this.impact,
    this.role,
    this.responsibilities = const [],
    this.metrics = const [],
    this.flagship = false,
  });
  final String title;
  final String category;
  final String tagline;
  final String description;
  final List<String> features;
  final List<String> tech;
  final List<ProjectPlatform> platforms;
  /// The app's own brand colour, used only as a backdrop behind its screens.
  final Color accent;
  final String? image;
  final String? icon;
  final List<String> screenshots;

  /// One line under the gallery on where the screens come from.
  final String? screenshotNote;
  final bool inProgress;
  final String? playStoreUrl;
  final String? appStoreUrl;
  final String? webUrl;
  final String? pubDevUrl;
  final String? githubUrl;
  final String? odooUrl;
  final String? videoUrl;
  final String? videoTitle;
  final bool featured;

  /// Case-study trio shown in the detail dialog (all three optional).
  final String? problem;
  final String? solution;
  final String? impact;

  /// What I was on this project, e.g. "Sole Flutter developer".
  final String? role;

  /// What I personally did (shown as the "my role" block).
  final List<String> responsibilities;

  /// Short facts as (value, label), at most three.
  final List<(String, String)> metrics;

  /// Shown as a large case-study row above the grid.
  final bool flagship;

  bool get hasCaseStudy => problem != null && solution != null && impact != null;

  bool get hasScreens => screenshots.isNotEmpty;

  /// YouTube id parsed from [videoUrl], used for the thumbnail.
  String? get videoId {
    final uri = videoUrl == null ? null : Uri.tryParse(videoUrl!);
    if (uri == null) return null;
    return uri.host.contains('youtu.be') ? uri.pathSegments.firstOrNull : uri.queryParameters['v'];
  }

  /// Filter tags used by the projects grid.
  List<String> get tags => [
        if (hasStoreLinks && pubDevUrl == null) 'On Stores',
        if (tech.any((t) => t.toLowerCase().contains('asp.net'))) 'ASP.NET',
        if (tech.any((t) => t.toLowerCase().contains('odoo'))) 'Odoo',
        if (tech.any((t) => t.toLowerCase().contains('firebase'))) 'Firebase',
        if (odooUrl != null) 'Odoo Store',
        if (videoUrl != null) 'Demo Video',
        if (platforms.contains(ProjectPlatform.web)) 'Web',
        if (platforms.contains(ProjectPlatform.package)) 'Open Source',
      ];

  bool get hasStoreLinks =>
      playStoreUrl != null || appStoreUrl != null || webUrl != null || pubDevUrl != null || odooUrl != null;
}

class Education {
  const Education({
    required this.degree,
    required this.institution,
    required this.year,
    this.logo,
  });
  final String degree;
  final String institution;
  final String year;
  final String? logo;
}

class Stat {
  const Stat({required this.value, required this.suffix, required this.label});
  final double value;
  final String suffix;
  final String label;
}

/// A service offered on the "Hire me" section.
class Service {
  const Service({
    required this.title,
    required this.description,
    required this.icon,
    required this.bullets,
  });
  final String title;
  final String description;
  final IconData icon;
  final List<String> bullets;
}

/// A quote from a client or colleague.
class Testimonial {
  const Testimonial({
    required this.quote,
    required this.name,
    required this.role,
    this.company,
    this.avatar,
    this.placeholder = false,
  });
  final String quote;
  final String name;
  final String role;
  final String? company;
  final String? avatar;

  /// True for sample cards that still need a real quote.
  final bool placeholder;
}

/// A store or registry where work is published (hero "Published on" strip).
class PublishedChannel {
  const PublishedChannel({
    required this.label,
    required this.detail,
    required this.color,
    this.asset,
    this.icon,
    this.url,
    this.projectFilter,
  });
  final String label;
  final String detail;
  final Color color;
  final String? asset;
  final IconData? icon;
  /// External link; when null the tile scrolls to Projects with [projectFilter].
  final String? url;
  final String? projectFilter;
}
