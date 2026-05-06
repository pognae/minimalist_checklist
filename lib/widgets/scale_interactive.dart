import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

/// 누를 때 살짝 줄어드는 스케일 피드백.
///
/// `onTap`(제스처 한 번 완료)을 사용해 웹·데스크톱에서도 안정적으로 동작합니다.
class ScaleInteractive extends StatefulWidget {
  const ScaleInteractive({
    super.key,
    required this.child,
    required this.onTap,
    this.minScale = 0.96,
  });

  final Widget child;
  final VoidCallback onTap;
  final double minScale;

  @override
  State<ScaleInteractive> createState() => _ScaleInteractiveState();
}

class _ScaleInteractiveState extends State<ScaleInteractive> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: (_) => setState(() => _pressed = true),
      onTapCancel: () => setState(() => _pressed = false),
      onTap: () {
        setState(() => _pressed = false);
        widget.onTap();
      },
      child: AnimatedScale(
        scale: _pressed ? widget.minScale : 1,
        duration: 90.ms,
        curve: Curves.easeOut,
        child: widget.child,
      ),
    );
  }
}
