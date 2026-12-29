import 'package:flutter/material.dart';
import 'package:visibility_detector/visibility_detector.dart';


/// Counts from zero to [value] once it scrolls into view.
class AnimatedCounter extends StatefulWidget {
  const AnimatedCounter({
    super.key,
    required this.value,
    required this.suffix,
    required this.label,
  });
  final double value;
  final String suffix;
  final String label;

  @override
  State<AnimatedCounter> createState() => _AnimatedCounterState();
}

class _AnimatedCounterState extends State<AnimatedCounter>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400),
  );
  late final Animation<double> _anim =
      CurvedAnimation(parent: _controller, curve: Curves.easeOutExpo);
  bool _started = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: ValueKey('counter_${widget.label}'),
      onVisibilityChanged: (info) {
        if (!_started && info.visibleFraction > .3) {
          _started = true;
          _controller.forward();
        }
      },
      child: AnimatedBuilder(
        animation: _anim,
        builder: (_, __) {
          final raw = _anim.value * widget.value;
          final v = widget.value % 1 == 0 ? raw.round().toString() : raw.toStringAsFixed(1);
          final text = Theme.of(context).textTheme;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: Text('$v${widget.suffix}', style: text.displayMedium!.copyWith(fontSize: 48)),
              ),
              const SizedBox(height: 4),
              Text(widget.label, style: text.bodyMedium),
            ],
          );
        },
      ),
    );
  }
}
