import 'dart:async';

import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';

/// A device frame that cycles through real screens of the Pragtech Healthcare
/// Management app (the "preview" of the code window in the hero).
class PhoneMockup extends StatelessWidget {
  const PhoneMockup({super.key, this.width = 200});
  final double width;

  /// Real captures of the healthcare app: patient home, appointments, login.
  static const List<String> screens = [
    'assets/images/screens/healthcare/s1.png',
    'assets/images/screens/healthcare/s2.png',
    'assets/images/screens/healthcare/s4.png',
  ];

  @override
  Widget build(BuildContext context) {
    final h = width * 2.05;
    return RepaintBoundary(
      child: Container(
      width: width,
      height: h,
      decoration: BoxDecoration(
        color: const Color(0xFF1A2138),
        borderRadius: BorderRadius.circular(width * .17),
        border: Border.all(color: const Color(0xFF2B3350), width: 3),
        boxShadow: [
          BoxShadow(color: AppColors.success.withValues(alpha: .22), blurRadius: 50, offset: const Offset(0, 20)),
          const BoxShadow(color: Colors.black87, blurRadius: 30, offset: Offset(0, 14)),
        ],
      ),
      padding: const EdgeInsets.all(7),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(width * .13),
        child: ColoredBox(
          color: const Color(0xFFF1F7F1),
          child: _ScreenCarousel(screens: screens),
        ),
      ),
    ),
    );
  }
}

/// Cross-fades through [screens], one every few seconds.
class _ScreenCarousel extends StatefulWidget {
  const _ScreenCarousel({required this.screens});
  final List<String> screens;

  @override
  State<_ScreenCarousel> createState() => _ScreenCarouselState();
}

class _ScreenCarouselState extends State<_ScreenCarousel> {
  static const _interval = Duration(milliseconds: 3600);
  Timer? _timer;
  int _index = 0;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    for (final s in widget.screens) {
      precacheImage(AssetImage(s), context);
    }
  }

  @override
  void initState() {
    super.initState();
    if (widget.screens.length > 1) {
      _timer = Timer.periodic(_interval, (_) {
        if (!mounted) return;
        setState(() => _index = (_index + 1) % widget.screens.length);
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 700),
      switchInCurve: Curves.easeOut,
      switchOutCurve: Curves.easeIn,
      layoutBuilder: (current, previous) => Stack(
        fit: StackFit.expand,
        children: [...previous, if (current != null) current],
      ),
      child: Image.asset(
        widget.screens[_index],
        key: ValueKey(_index),
        fit: BoxFit.cover,
        alignment: Alignment.topCenter,
        filterQuality: FilterQuality.medium,
      ),
    );
  }
}
