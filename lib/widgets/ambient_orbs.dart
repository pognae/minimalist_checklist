import 'dart:math' as math;

import 'package:flutter/material.dart';

/// 배경 위를 아주 천천히 떠다니는 반투명 원.
class AmbientOrbs extends StatefulWidget {
  const AmbientOrbs({super.key});

  @override
  State<AmbientOrbs> createState() => _AmbientOrbsState();
}

class _AmbientOrbsState extends State<AmbientOrbs>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c;

  @override
  void initState() {
    super.initState();
    _c = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 38),
    )..repeat();
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;
        final h = constraints.maxHeight;
        return AnimatedBuilder(
          animation: _c,
          builder: (context, _) {
            final t = _c.value * 2 * math.pi;
            return Stack(
              clipBehavior: Clip.none,
              children: [
                _Orb(
                  diameter: w * 0.55,
                  color: Colors.white.withValues(alpha: 0.14),
                  offset: Offset(
                    w * 0.08 + math.sin(t * 0.7) * 22,
                    h * 0.05 + math.cos(t * 0.55) * 18,
                  ),
                ),
                _Orb(
                  diameter: w * 0.42,
                  color: Colors.white.withValues(alpha: 0.11),
                  offset: Offset(
                    w * 0.52 + math.cos(t * 0.62 + 1.2) * 26,
                    h * 0.35 + math.sin(t * 0.48 + 0.4) * 24,
                  ),
                ),
                _Orb(
                  diameter: w * 0.36,
                  color: Colors.white.withValues(alpha: 0.09),
                  offset: Offset(
                    w * 0.18 + math.cos(t * 0.5 + 2.1) * 20,
                    h * 0.62 + math.sin(t * 0.58 + 1.7) * 30,
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }
}

class _Orb extends StatelessWidget {
  const _Orb({
    required this.diameter,
    required this.color,
    required this.offset,
  });

  final double diameter;
  final Color color;
  final Offset offset;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: offset.dx,
      top: offset.dy,
      child: IgnorePointer(
        child: Container(
          width: diameter,
          height: diameter,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: color,
          ),
        ),
      ),
    );
  }
}
