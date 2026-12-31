import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/utils/url_utils.dart';
import '../../../data/models/models.dart';
import '../device_frame.dart';
import '../pressable.dart';

/// One line with a check mark, used for work done and functions.
class CheckItem extends StatelessWidget {
  const CheckItem(this.text, {super.key, this.fontSize = 14.5});
  final String text;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 9),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(padding: EdgeInsets.only(top: 3), child: Icon(Icons.check_rounded, size: 16, color: AppColors.primary)),
          const SizedBox(width: 9),
          Expanded(
            child: Text(text, style: Theme.of(context).textTheme.bodyMedium!.copyWith(fontSize: fontSize, height: 1.5)),
          ),
        ],
      ),
    );
  }
}

/// A small heading with check items under it.
class CheckList extends StatelessWidget {
  const CheckList({super.key, required this.title, required this.items, this.fontSize = 14.5});
  final String title;
  final Iterable<String> items;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(color: AppColors.textPrimary, fontSize: 15, fontWeight: FontWeight.w700)),
        const SizedBox(height: 10),
        for (final i in items) CheckItem(i, fontSize: fontSize),
      ],
    );
  }
}

/// Up to three short facts, value over label.
class ProjectMetrics extends StatelessWidget {
  const ProjectMetrics({super.key, required this.project});
  final Project project;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final (value, label) in project.metrics)
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: Text(value, style: text.headlineMedium!.copyWith(color: AppColors.primary, fontWeight: FontWeight.w700)),
                  ),
                  const SizedBox(height: 2),
                  Text(label, style: text.bodyMedium!.copyWith(fontSize: 13.5, height: 1.4)),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

IconData platformIcon(ProjectPlatform p) => switch (p) {
      ProjectPlatform.android => FontAwesomeIcons.android.data,
      ProjectPlatform.ios => FontAwesomeIcons.apple.data,
      ProjectPlatform.web => FontAwesomeIcons.globe.data,
      ProjectPlatform.package => FontAwesomeIcons.boxOpen.data,
      ProjectPlatform.api => Icons.dns_rounded,
    };

/// The app's own icon, or a plain tile for projects without one.
class ProjectIcon extends StatelessWidget {
  const ProjectIcon({super.key, required this.project, this.size = 40});
  final Project project;
  final double size;

  @override
  Widget build(BuildContext context) {
    final p = project;
    return ClipRRect(
      borderRadius: BorderRadius.circular(size * .24),
      child: p.icon != null
          ? Image.asset(p.icon!, width: size, height: size, fit: BoxFit.cover, filterQuality: FilterQuality.medium)
          : Container(
              width: size,
              height: size,
              color: Color.alphaBlend(p.accent.withValues(alpha: .7), AppColors.surfaceElevated),
              child: Icon(platformIcon(p.platforms.first), size: size * .44, color: Colors.white),
            ),
    );
  }
}

/// A link to a store, site or repository.
class ProjectLink {
  const ProjectLink(this.label, this.url, {this.asset, this.icon});
  final String label;
  final String url;
  final String? asset;
  final IconData? icon;

  static List<ProjectLink> of(Project p) => [
        if (p.playStoreUrl != null) ProjectLink('Google Play', p.playStoreUrl!, asset: 'assets/images/play_store.png'),
        if (p.appStoreUrl != null) ProjectLink('App Store', p.appStoreUrl!, asset: 'assets/images/app_store.png'),
        if (p.odooUrl != null) ProjectLink('Odoo Apps Store', p.odooUrl!, icon: Icons.storefront_rounded),
        if (p.webUrl != null) ProjectLink('Website', p.webUrl!, icon: FontAwesomeIcons.globe.data),
        if (p.pubDevUrl != null) ProjectLink('pub.dev', p.pubDevUrl!, icon: FontAwesomeIcons.dartLang.data),
        if (p.githubUrl != null) ProjectLink('GitHub', p.githubUrl!, icon: FontAwesomeIcons.github.data),
        if (p.videoUrl != null) ProjectLink('Demo video', p.videoUrl!, icon: FontAwesomeIcons.youtube.data),
      ];
}

/// Store link as a button: icon only on cards, icon and name elsewhere.
class ProjectLinkButton extends StatelessWidget {
  const ProjectLinkButton(this.link, {super.key, this.iconOnly = false});
  final ProjectLink link;
  final bool iconOnly;

  @override
  Widget build(BuildContext context) {
    final glyph = SizedBox.square(
      dimension: 18,
      child: link.asset != null
          ? Image.asset(link.asset!, fit: BoxFit.contain, filterQuality: FilterQuality.medium)
          : Icon(link.icon, size: 16, color: AppColors.textPrimary),
    );
    final button = Pressable(
      onTap: () => UrlUtils.open(link.url),
      semanticLabel: link.label,
      ringRadius: 10,
      builder: (context, s) => AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: iconOnly ? const EdgeInsets.all(9) : const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
        decoration: BoxDecoration(
          color: AppColors.surfaceElevated,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: s.highlighted ? AppColors.primary : AppColors.borderStrong),
        ),
        child: iconOnly
            ? glyph
            : Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  glyph,
                  const SizedBox(width: 9),
                  Flexible(
                    child: Text(link.label, style: const TextStyle(color: AppColors.textPrimary, fontSize: 14, fontWeight: FontWeight.w600)),
                  ),
                ],
              ),
      ),
    );
    return iconOnly ? Tooltip(message: link.label, child: button) : button;
  }
}

/// Backdrop in the app's own colour, toned down to sit on the dark page.
BoxDecoration projectBackdrop(Color accent) => BoxDecoration(
      gradient: LinearGradient(
        colors: [
          Color.alphaBlend(accent.withValues(alpha: .42), AppColors.surfaceElevated),
          Color.alphaBlend(accent.withValues(alpha: .14), AppColors.surfaceElevated),
        ],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
    );

/// A web screenshot in a plain browser window.
class BrowserFrame extends StatelessWidget {
  const BrowserFrame({super.key, required this.image, this.fit = BoxFit.cover});
  final String image;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: const Color(0xFF0B0B0D),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF45454F)),
        boxShadow: const [BoxShadow(color: Color(0x73000000), blurRadius: 28, offset: Offset(0, 14))],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.all(9),
            child: Row(
              children: [
                for (var i = 0; i < 3; i++)
                  Container(
                    width: 8,
                    height: 8,
                    margin: const EdgeInsets.only(right: 6),
                    decoration: const BoxDecoration(color: Color(0xFF45454F), shape: BoxShape.circle),
                  ),
              ],
            ),
          ),
          Flexible(child: Image.asset(image, fit: fit, alignment: Alignment.topCenter, filterQuality: FilterQuality.medium)),
        ],
      ),
    );
  }
}

/// Card header: up to three phones, or the web page in a browser window.
class ProjectVisual extends StatelessWidget {
  const ProjectVisual({super.key, required this.project});
  final Project project;

  @override
  Widget build(BuildContext context) {
    final p = project;
    return DecoratedBox(
      decoration: projectBackdrop(p.accent),
      child: p.hasScreens
          ? LayoutBuilder(
              builder: (context, c) {
                final shots = p.screenshots.take(3).toList();
                final w = c.maxWidth * .29;
                Widget phone(int i, double x, double y) =>
                    Positioned(left: c.maxWidth * x - w / 2, top: c.maxHeight * y, child: DeviceFrame(image: shots[i], width: w));
                return Stack(
                  clipBehavior: Clip.hardEdge,
                  children: switch (shots.length) {
                    1 => [phone(0, .5, .1)],
                    2 => [phone(0, .33, .1), phone(1, .67, .22)],
                    _ => [phone(1, .19, .22), phone(2, .81, .22), phone(0, .5, .1)],
                  },
                );
              },
            )
          : p.image != null
              ? Padding(padding: const EdgeInsets.fromLTRB(24, 24, 24, 0), child: BrowserFrame(image: p.image!))
              : Center(child: ProjectIcon(project: p, size: 88)),
    );
  }
}
