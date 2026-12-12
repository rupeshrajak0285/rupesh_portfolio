import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

/// Builds [child] a few frames after the first paint so the hero gets on
/// screen before below-the-fold sections are laid out. Until then a
/// placeholder of [placeholderHeight] keeps the scroll extent roughly right.
class DeferredBuild extends StatefulWidget {
  const DeferredBuild({super.key, required this.child, this.frames = 1, this.placeholderHeight = 720});
  final Widget child;
  /// How many frames to wait after this widget first builds.
  final int frames;
  final double placeholderHeight;

  @override
  State<DeferredBuild> createState() => _DeferredBuildState();
}

class _DeferredBuildState extends State<DeferredBuild> {
  bool _ready = false;
  int _left = 0;

  @override
  void initState() {
    super.initState();
    _left = widget.frames;
    _schedule();
  }

  void _schedule() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (--_left <= 0) {
        setState(() => _ready = true);
      } else {
        _schedule();
      }
    });
  }

  @override
  Widget build(BuildContext context) => _ready ? widget.child : SizedBox(height: widget.placeholderHeight, width: double.infinity);
}
