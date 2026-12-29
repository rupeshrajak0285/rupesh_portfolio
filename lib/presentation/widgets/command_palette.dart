import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../core/theme/app_colors.dart';
import '../../core/utils/url_utils.dart';
import '../../data/portfolio_data.dart';
import '../../services/firebase_service.dart';
import '../providers/nav_provider.dart';
import '../sections/projects_section.dart';

class PaletteCommand {
  const PaletteCommand(this.label, this.hint, this.icon, this.run, {this.keywords = ''});
  final String label, hint, keywords;
  final IconData icon;
  final VoidCallback run;

  /// Every typed word has to appear somewhere.
  bool matches(String query) {
    final text = '$label $hint $keywords'.toLowerCase();
    return query.toLowerCase().split(RegExp(r'\s+')).every(text.contains);
  }
}

/// Search over sections, projects and actions (Ctrl K / ⌘K).
class CommandPalette extends StatefulWidget {
  const CommandPalette({super.key, required this.commands});
  final List<PaletteCommand> commands;

  static Future<void> show(BuildContext context, NavProvider nav) async {
    FirebaseService.instance.logEvent('palette_open');
    final picked = await showDialog<PaletteCommand>(
      context: context,
      barrierColor: Colors.black.withValues(alpha: .7),
      builder: (_) => CommandPalette(commands: _commands(context, nav)),
    );
    picked?.run();
  }

  static List<PaletteCommand> _commands(BuildContext context, NavProvider nav) => [
        PaletteCommand('Open resume', 'PDF', FontAwesomeIcons.fileArrowDown.data, UrlUtils.openResume, keywords: 'cv download'),
        PaletteCommand('Send a message', 'Contact form', FontAwesomeIcons.paperPlane.data, () => nav.openContactForm(), keywords: 'hire contact'),
        PaletteCommand('Copy e-mail address', PortfolioData.email, FontAwesomeIcons.envelope.data, () {
          Clipboard.setData(const ClipboardData(text: PortfolioData.email));
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('E-mail address copied')));
        }),
        for (final s in NavSection.values)
          PaletteCommand(s.label, 'Section', Icons.tag_rounded, () => nav.scrollTo(s)),
        for (final p in PortfolioData.projects)
          PaletteCommand(p.title, p.category, Icons.apps_rounded, () => openProject(context, p), keywords: p.tech.join(' ')),
      ];

  @override
  State<CommandPalette> createState() => _CommandPaletteState();
}

class _CommandPaletteState extends State<CommandPalette> {
  static const _rowHeight = 54.0;
  final _scroll = ScrollController();
  String _query = '';
  int _index = 0;

  List<PaletteCommand> get _results => [for (final c in widget.commands) if (_query.isEmpty || c.matches(_query)) c];

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  void _move(int by) {
    final count = _results.length;
    if (count == 0) return;
    setState(() => _index = (_index + by) % count);
    final top = _index * _rowHeight;
    final view = _scroll.position;
    if (top < view.pixels) {
      _scroll.jumpTo(top);
    } else if (top + _rowHeight > view.pixels + view.viewportDimension) {
      _scroll.jumpTo(top + _rowHeight - view.viewportDimension);
    }
  }

  void _pick() {
    final r = _results;
    if (r.isNotEmpty) Navigator.of(context).pop(r[_index]);
  }

  @override
  Widget build(BuildContext context) {
    final results = _results;
    return Dialog(
      alignment: const Alignment(0, -.5),
      backgroundColor: AppColors.surface,
      insetPadding: const EdgeInsets.all(16),
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20), side: const BorderSide(color: AppColors.borderStrong)),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 600, maxHeight: 440),
        child: CallbackShortcuts(
          bindings: {
            const SingleActivator(LogicalKeyboardKey.arrowDown): () => _move(1),
            const SingleActivator(LogicalKeyboardKey.arrowUp): () => _move(-1),
          },
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                autofocus: true,
                onChanged: (v) => setState(() {
                  _query = v.trim();
                  _index = 0;
                  if (_scroll.hasClients) _scroll.jumpTo(0);
                }),
                onSubmitted: (_) => _pick(),
                style: const TextStyle(color: AppColors.textPrimary, fontSize: 17),
                decoration: const InputDecoration(
                  hintText: 'Search projects, skills or sections',
                  prefixIcon: Icon(Icons.search_rounded, color: AppColors.textSecondary),
                  filled: false,
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 18),
                ),
              ),
              const Divider(height: 1, color: AppColors.border),
              Flexible(
                child: results.isEmpty
                    ? const Padding(
                        padding: EdgeInsets.all(24),
                        child: Text('Nothing found. Try "Odoo", "Firebase" or "resume".', style: TextStyle(color: AppColors.textSecondary)),
                      )
                    : ListView.builder(
                        controller: _scroll,
                        shrinkWrap: true,
                        itemExtent: _rowHeight,
                        itemCount: results.length,
                        itemBuilder: (context, i) => _row(results[i], i == _index),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _row(PaletteCommand c, bool selected) => Material(
        color: selected ? AppColors.primary.withValues(alpha: .16) : Colors.transparent,
        child: InkWell(
          onTap: () => Navigator.of(context).pop(c),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Row(
              children: [
                SizedBox(width: 20, child: Icon(c.icon, size: 16, color: selected ? AppColors.primary : AppColors.textMuted)),
                const SizedBox(width: 14),
                Expanded(
                  flex: 3,
                  child: Text(c.label, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.w600, fontSize: 14.5)),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 2,
                  child: Text(c.hint, maxLines: 1, overflow: TextOverflow.ellipsis, textAlign: TextAlign.end, style: const TextStyle(color: AppColors.textSecondary, fontSize: 12.5)),
                ),
              ],
            ),
          ),
        ),
      );
}
