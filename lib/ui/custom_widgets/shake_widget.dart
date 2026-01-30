import 'dart:math' as math;

import 'package:flutter/cupertino.dart' show StatefulWidget, AnimationController, Widget, State, SingleTickerProviderStateMixin, Animation, BuildContext, Curves, CurvedAnimation, AnimationStatus, Transform, Offset, AnimatedBuilder;

class ShakeWidget extends StatefulWidget {
  const ShakeWidget({
    super.key,
    required this.child,
    this.delta = 10,                 // shake amplitude (px)
    this.duration = const Duration(milliseconds: 450),
  });

  final Widget child;
  final double delta;
  final Duration duration;

  @override
  State<ShakeWidget> createState() => ShakeWidgetState();
}

class ShakeWidgetState extends State<ShakeWidget> with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _anim;

  void shake() {
    if (!mounted) return;
    _ctrl.forward(from: 0);
  }

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: widget.duration);
    // Use a sine wave for a subtle “shrug”
    _anim = CurvedAnimation(parent: _ctrl, curve: Curves.easeOut)
      ..addStatusListener((s) {
        if (s == AnimationStatus.completed) _ctrl.stop();
      });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _anim,
      builder: (_, child) {
        // 0..1  ->  0..(2π) * 3 waves
        final t = _anim.value * 2 * 3.1415926535 * 3;
        final dx = math.sin(t) * widget.delta; // requires dart:math
        return Transform.translate(offset: Offset(dx, 0), child: child);
      },
      child: widget.child,
    );
  }
}
