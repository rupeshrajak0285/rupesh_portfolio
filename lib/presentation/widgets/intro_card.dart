import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_colors.dart';
import '../../core/utils/linkedin_url.dart';
import '../../services/browser_info.dart';
import '../../services/firebase_service.dart';
import '../../services/visitor_stats.dart';
import '../providers/nav_provider.dart';

/// Shows [IntroCard] once the visitor has scrolled past the hero, until they
/// answer or close it. Never blocks the page, and never returns after that.
class IntroPrompt extends StatefulWidget {
  const IntroPrompt({super.key});

  @override
  State<IntroPrompt> createState() => _IntroPromptState();
}

class _IntroPromptState extends State<IntroPrompt> {
  static const _key = 'rp_intro';
  bool _shown = false;
  bool _closed = BrowserInfo.storageGet(_key) != null || VisitorStats.isOwner;

  void _close() {
    BrowserInfo.storageSet(_key, '1');
    setState(() => _closed = true);
  }

  @override
  Widget build(BuildContext context) {
    // Latched: scrolling back up must not unmount a half-typed name.
    _shown = _shown || (context.select((NavProvider n) => n.pastHero) && FirebaseService.instance.isReady);
    // Still Positioned: an unpositioned child would shrink the page's Stack.
    if (_closed || !_shown) return const Positioned(left: 0, bottom: 0, child: SizedBox.shrink());
    final wide = MediaQuery.sizeOf(context).width >= 900;
    // The contact form asks the same things, and the card would cover the details.
    final inContact = context.select((NavProvider n) => n.active == NavSection.contact);
    return Positioned(
      left: 24,
      right: wide ? null : 88, // clear of the back-to-top button
      bottom: 24,
      child: Visibility(
        visible: !inContact,
        maintainState: true, // keeps what was typed
        child: IntroCard(
          startOpen: wide,
          onSend: VisitorStats.instance.sendIntro,
          // Kept for the next load only once it was sent or closed.
          onSent: () => BrowserInfo.storageSet(_key, '1'),
          onClose: _close,
        ),
      ),
    );
  }
}

/// Optional "who is visiting?" card: a name and, if they like, a LinkedIn link.
class IntroCard extends StatefulWidget {
  const IntroCard({super.key, required this.onSend, required this.onClose, this.onSent, this.startOpen = true});

  final Future<bool> Function(String name, String? linkedin) onSend;
  final VoidCallback onClose;
  final VoidCallback? onSent;
  final bool startOpen;

  @override
  State<IntroCard> createState() => _IntroCardState();
}

class _IntroCardState extends State<IntroCard> {
  final _form = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _linkedin = TextEditingController();
  late bool _open = widget.startOpen;
  bool _sending = false, _sent = false, _failed = false;

  @override
  void dispose() {
    _name.dispose();
    _linkedin.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    if (_sending || !_form.currentState!.validate()) return;
    setState(() => _sending = true);
    final ok = await widget.onSend(_name.text.trim(), LinkedInUrl.normalize(_linkedin.text));
    if (ok) widget.onSent?.call();
    if (!mounted) return;
    setState(() {
      _sending = false;
      _sent = ok;
      _failed = !ok;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomLeft,
      widthFactor: 1,
      heightFactor: 1,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: 330, maxHeight: MediaQuery.sizeOf(context).height * .7),
        child: Material(
          color: AppColors.surfaceElevated,
          elevation: 12,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: const BorderSide(color: AppColors.borderStrong),
          ),
          clipBehavior: Clip.antiAlias,
          child: _open ? SingleChildScrollView(padding: const EdgeInsets.fromLTRB(18, 8, 8, 16), child: _body()) : _pill(),
        ),
      ),
    );
  }

  Widget _closeButton() => IconButton(
        tooltip: 'Close',
        onPressed: widget.onClose,
        icon: const Icon(Icons.close_rounded, size: 18, color: AppColors.textMuted),
      );

  Widget _pill() => Row(mainAxisSize: MainAxisSize.min, children: [
        Flexible(
          child: InkWell(
            onTap: () => setState(() => _open = true),
            child: const Padding(
              padding: EdgeInsets.fromLTRB(16, 14, 4, 14),
              child: Text('Visiting? Say hello', style: TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.w600)),
            ),
          ),
        ),
        _closeButton(),
      ]);

  Widget _body() => Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Expanded(
              child: Text(_sent ? 'Thank you!' : 'Who is visiting?',
                  style: const TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.w700, fontSize: 16)),
            ),
            _closeButton(),
          ]),
          Padding(
            padding: const EdgeInsets.only(right: 10),
            child: _sent
                ? const Text('I will know you stopped by.', style: TextStyle(color: AppColors.textSecondary))
                : _fields(),
          ),
        ],
      );

  Widget _fields() => Form(
        key: _form,
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          const Text('Optional. This tells me who stopped by.',
              style: TextStyle(color: AppColors.textSecondary, fontSize: 13)),
          const SizedBox(height: 12),
          _field(_name, 'Your name', 120, (v) => (v ?? '').trim().isEmpty ? 'Required' : null),
          const SizedBox(height: 10),
          _field(_linkedin, 'LinkedIn link (optional)', 300, LinkedInUrl.validate),
          if (_failed)
            const Padding(
              padding: EdgeInsets.only(top: 8),
              child: Text('Could not send. Please try again.', style: TextStyle(color: AppColors.pink, fontSize: 13)),
            ),
          const SizedBox(height: 12),
          FilledButton(onPressed: _sending ? null : _send, child: Text(_sending ? 'Sending…' : 'Send')),
        ]),
      );

  Widget _field(TextEditingController c, String hint, int max, String? Function(String?) validator) => TextFormField(
        controller: c,
        maxLength: max,
        validator: validator,
        onFieldSubmitted: (_) => _send(),
        style: const TextStyle(color: AppColors.textPrimary, fontSize: 14.5),
        decoration: InputDecoration(
          hintText: hint,
          counterText: '',
          isDense: true,
          contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        ),
      );
}
