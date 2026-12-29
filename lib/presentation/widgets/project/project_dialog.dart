import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/utils/url_utils.dart';
import '../../../data/models/models.dart';
import '../../../services/firebase_service.dart';
import '../../../services/project_links.dart';
import '../device_frame.dart';
import '../equal_grid.dart';
import '../tag_chip.dart';
import 'project_parts.dart';

/// Opens the case-study dialog for [project].
void openProject(BuildContext context, Project project) {
  FirebaseService.instance.logEvent('project_open', {'project': project.title});
  showDialog(
    context: context,
    barrierColor: Colors.black.withValues(alpha: .8),
    builder: (_) => ProjectDetailDialog(project: project),
  );
}

/// Case study: screens, overview, what I did, main functions, technology and links.
class ProjectDetailDialog extends StatelessWidget {
  const ProjectDetailDialog({super.key, required this.project});
  final Project project;

  /// Splits a long description into paragraphs of two sentences.
  static List<String> paragraphs(String text) {
    final sentences = <String>[];
    var start = 0;
    for (final m in RegExp(r'[.!?]\s+(?=[A-Z])').allMatches(text)) {
      sentences.add(text.substring(start, m.start + 1));
      start = m.end;
    }
    sentences.add(text.substring(start));
    return [for (var i = 0; i < sentences.length; i += 2) sentences.skip(i).take(2).join(' ')];
  }

  @override
  Widget build(BuildContext context) {
    final p = project;
    final isMobile = Responsive.isMobile(context);
    final isDesktop = Responsive.isDesktop(context);
    final text = Theme.of(context).textTheme;

    Widget block(String title, Widget child) => Padding(
      padding: const EdgeInsets.only(bottom: 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(title, style: text.titleLarge),
          const SizedBox(height: 14),
          child,
        ],
      ),
    );

    final parts = paragraphs(p.description);
    final links = ProjectLink.of(p);
    final linkRow = links.isEmpty
        ? null
        : Padding(
            padding: const EdgeInsets.only(bottom: 24),
            child: Wrap(spacing: 10, runSpacing: 10, children: [for (final l in links) ProjectLinkButton(l)]),
          );
    final role = _RoleBlock(project: p);
    final tech = block('Technology', Wrap(spacing: 8, runSpacing: 8, children: [for (final t in p.tech) TagChip(t)]));
    final story = [
      // Case studies tell the same story in three short cells.
      if (!p.hasCaseStudy)
        block(
          'About the project',
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final (i, t) in parts.indexed)
                Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: Text(t, style: i == 0 ? text.bodyLarge!.copyWith(color: AppColors.textPrimary, fontSize: 18) : text.bodyLarge),
                ),
            ],
          ),
        ),
      if (p.hasCaseStudy)
        block(
          'Problem, solution and result',
          EqualGrid(
            columns: isDesktop ? 3 : 1,
            gap: 12,
            children: [
              _CaseCell(label: 'Problem', text: p.problem!),
              _CaseCell(label: 'Solution', text: p.solution!),
              _CaseCell(label: 'Result', text: p.impact!),
            ],
          ),
        ),
      block(
        'Main functions',
        EqualGrid(
          columns: isMobile ? 1 : 2,
          gap: 4,
          children: [
            for (final f in p.features)
              Padding(
                padding: EdgeInsets.only(right: isMobile ? 0 : 20),
                child: CheckItem(f, fontSize: 15.5),
              ),
          ],
        ),
      ),
      if (p.videoUrl != null) block('Demo video', _VideoCard(project: p)),
    ];

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.all(isMobile ? 10 : 32),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1440),
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: AppColors.borderStrong),
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _Header(project: p),
              const Divider(height: 1, color: AppColors.border),
              Flexible(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (p.hasScreens)
                        DecoratedBox(
                          decoration: projectBackdrop(p.accent),
                          child: _Gallery(project: p, height: isMobile ? 380 : (isDesktop ? 520 : 460)),
                        )
                      else if (p.image != null)
                        Container(
                          decoration: projectBackdrop(p.accent),
                          padding: EdgeInsets.all(isMobile ? 16 : 40),
                          child: Center(
                            child: ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 980),
                              child: BrowserFrame(image: p.image!, fit: BoxFit.fitWidth),
                            ),
                          ),
                        ),
                      if (p.screenshotNote != null)
                        Padding(
                          padding: EdgeInsets.fromLTRB(isMobile ? 20 : 40, 12, isMobile ? 20 : 40, 0),
                          child: Text(p.screenshotNote!, style: const TextStyle(color: AppColors.textMuted, fontSize: 13.5)),
                        ),
                      Padding(
                        padding: EdgeInsets.fromLTRB(isMobile ? 20 : 40, 28, isMobile ? 20 : 40, 8),
                        child: isDesktop
                            ? Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    flex: 13,
                                    child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: story),
                                  ),
                                  const SizedBox(width: 48),
                                  Expanded(
                                    flex: 7,
                                    child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [if (linkRow != null) linkRow, role, tech]),
                                  ),
                                ],
                              )
                            : Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [if (linkRow != null) linkRow, role, ...story, tech]),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.project});
  final Project project;

  @override
  Widget build(BuildContext context) {
    final p = project;
    final isMobile = Responsive.isMobile(context);
    final text = Theme.of(context).textTheme;
    return Padding(
      padding: EdgeInsets.fromLTRB(isMobile ? 20 : 40, isMobile ? 18 : 26, isMobile ? 8 : 24, isMobile ? 18 : 26),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!isMobile) ...[ProjectIcon(project: p, size: 64), const SizedBox(width: 20)],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(p.title, style: text.headlineMedium!.copyWith(fontSize: isMobile ? 23 : 30, height: 1.2)),
                const SizedBox(height: 6),
                Text(p.tagline, style: text.bodyLarge!.copyWith(fontSize: isMobile ? 15 : 17, height: 1.5)),
                const SizedBox(height: 8),
                Text([p.category, if (p.inProgress) 'In progress'].join('  |  '), style: const TextStyle(color: AppColors.textMuted, fontSize: 13.5)),
              ],
            ),
          ),
          // Stacked on phones, so the title keeps its width.
          Flex(
            direction: isMobile ? Axis.vertical : Axis.horizontal,
            mainAxisSize: MainAxisSize.min,
            verticalDirection: isMobile ? VerticalDirection.up : VerticalDirection.down,
            children: [
              _CopyLinkButton(project: p),
              IconButton(
                onPressed: () => Navigator.of(context).pop(),
                tooltip: 'Close',
                icon: const Icon(Icons.close_rounded, color: AppColors.textPrimary),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// What I was on the project, its facts and what I personally did.
class _RoleBlock extends StatelessWidget {
  const _RoleBlock({required this.project});
  final Project project;

  @override
  Widget build(BuildContext context) {
    final p = project;
    final text = Theme.of(context).textTheme;
    return Container(
      margin: const EdgeInsets.only(bottom: 32),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('What I did', style: text.titleLarge),
          if (p.role != null) ...[
            const SizedBox(height: 4),
            Text(
              p.role!,
              style: text.bodyMedium!.copyWith(color: AppColors.primary, fontWeight: FontWeight.w600),
            ),
          ],
          if (p.metrics.isNotEmpty) ...[const SizedBox(height: 18), ProjectMetrics(project: p)],
          const SizedBox(height: 18),
          for (final r in p.responsibilities) CheckItem(r, fontSize: 15),
        ],
      ),
    );
  }
}

class _CaseCell extends StatelessWidget {
  const _CaseCell({required this.label, required this.text});
  final String label;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(color: AppColors.primary, fontSize: 14.5, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          Text(text, style: Theme.of(context).textTheme.bodyMedium),
        ],
      ),
    );
  }
}

/// Copies a link that opens this case study directly.
class _CopyLinkButton extends StatefulWidget {
  const _CopyLinkButton({required this.project});
  final Project project;

  @override
  State<_CopyLinkButton> createState() => _CopyLinkButtonState();
}

class _CopyLinkButtonState extends State<_CopyLinkButton> {
  bool _copied = false;

  Future<void> _copy() async {
    await Clipboard.setData(ClipboardData(text: ProjectLinks.urlFor(widget.project)));
    if (!mounted) return;
    setState(() => _copied = true);
    await Future<void>.delayed(const Duration(seconds: 2));
    if (mounted) setState(() => _copied = false);
  }

  @override
  Widget build(BuildContext context) => IconButton(
    onPressed: _copy,
    tooltip: _copied ? 'Link copied' : 'Copy link',
    icon: Icon(_copied ? Icons.check_rounded : Icons.link_rounded, color: _copied ? AppColors.success : AppColors.textSecondary),
  );
}

/// YouTube demo: thumbnail with a play button that opens the video.
class _VideoCard extends StatelessWidget {
  const _VideoCard({required this.project});
  final Project project;

  @override
  Widget build(BuildContext context) {
    final p = project;
    final id = p.videoId;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () {
          FirebaseService.instance.logEvent('video_open', {'project': p.title});
          UrlUtils.open(p.videoUrl!);
        },
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Container(
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.border),
              borderRadius: BorderRadius.circular(16),
            ),
            child: AspectRatio(
              aspectRatio: 16 / 9,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  if (id != null)
                    Image.network(
                      'https://i.ytimg.com/vi/$id/hqdefault.jpg',
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(color: AppColors.surfaceElevated),
                    )
                  else
                    Container(color: AppColors.surfaceElevated),
                  Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Colors.transparent, Colors.black87]),
                    ),
                  ),
                  Center(
                    child: Container(
                      width: 68,
                      height: 68,
                      decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.red.shade600),
                      child: const Icon(Icons.play_arrow_rounded, color: Colors.white, size: 42),
                    ),
                  ),
                  Positioned(
                    left: 16,
                    right: 16,
                    bottom: 12,
                    child: Row(
                      children: [
                        Icon(FontAwesomeIcons.youtube.data, size: 16, color: Colors.white),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            p.videoTitle ?? 'Watch demo on YouTube',
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 13.5),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Horizontal strip of framed screenshots; tap to open the full-screen viewer.
class _Gallery extends StatelessWidget {
  const _Gallery({required this.project, required this.height});
  final Project project;
  final double height;

  @override
  Widget build(BuildContext context) {
    final w = DeviceFrame.widthFor(height);
    return SizedBox(
      height: height + 24,
      child: ScrollConfiguration(
        behavior: ScrollConfiguration.of(context).copyWith(dragDevices: {PointerDeviceKind.touch, PointerDeviceKind.mouse, PointerDeviceKind.trackpad}),
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          itemCount: project.screenshots.length,
          separatorBuilder: (_, __) => const SizedBox(width: 18),
          itemBuilder: (context, i) => MouseRegion(
            cursor: SystemMouseCursors.click,
            child: GestureDetector(
              onTap: () => _openViewer(context, i),
              child: DeviceFrame(image: project.screenshots[i], width: w),
            ),
          ),
        ),
      ),
    );
  }

  void _openViewer(BuildContext context, int index) {
    showDialog(
      context: context,
      barrierColor: Colors.black.withValues(alpha: .92),
      builder: (_) => _ScreenshotViewer(images: project.screenshots, initial: index, accent: project.accent),
    );
  }
}

class _ScreenshotViewer extends StatefulWidget {
  const _ScreenshotViewer({required this.images, required this.initial, required this.accent});
  final List<String> images;
  final int initial;
  final Color accent;

  @override
  State<_ScreenshotViewer> createState() => _ScreenshotViewerState();
}

class _ScreenshotViewerState extends State<_ScreenshotViewer> {
  late final PageController _controller = PageController(initialPage: widget.initial);
  late int _index = widget.initial;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _go(int delta) {
    final next = (_index + delta).clamp(0, widget.images.length - 1);
    _controller.animateToPage(next, duration: const Duration(milliseconds: 300), curve: Curves.easeOutCubic);
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final frameW = DeviceFrame.widthFor(size.height * .82);
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.zero,
      child: Stack(
        children: [
          PageView.builder(
            controller: _controller,
            itemCount: widget.images.length,
            onPageChanged: (i) => setState(() => _index = i),
            itemBuilder: (_, i) => Center(
              child: InteractiveViewer(
                maxScale: 3,
                child: DeviceFrame(image: widget.images[i], width: frameW.clamp(180.0, 460.0), glow: widget.accent),
              ),
            ),
          ),
          Positioned(
            top: 20,
            right: 20,
            child: IconButton.filled(
              style: IconButton.styleFrom(backgroundColor: Colors.white12),
              onPressed: () => Navigator.of(context).pop(),
              icon: const Icon(Icons.close_rounded, color: Colors.white),
            ),
          ),
          Positioned(
            left: 16,
            top: 0,
            bottom: 0,
            child: Center(
              child: _NavBtn(icon: Icons.chevron_left_rounded, onTap: _index > 0 ? () => _go(-1) : null),
            ),
          ),
          Positioned(
            right: 16,
            top: 0,
            bottom: 0,
            child: Center(
              child: _NavBtn(icon: Icons.chevron_right_rounded, onTap: _index < widget.images.length - 1 ? () => _go(1) : null),
            ),
          ),
          Positioned(
            bottom: 24,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                decoration: BoxDecoration(color: Colors.white12, borderRadius: BorderRadius.circular(999)),
                child: Text(
                  '${_index + 1} / ${widget.images.length}',
                  style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _NavBtn extends StatelessWidget {
  const _NavBtn({required this.icon, required this.onTap});
  final IconData icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return IconButton.filled(
      style: IconButton.styleFrom(backgroundColor: Colors.white12, disabledBackgroundColor: Colors.white.withValues(alpha: .04)),
      onPressed: onTap,
      icon: Icon(icon, color: onTap == null ? Colors.white24 : Colors.white, size: 30),
    );
  }
}
