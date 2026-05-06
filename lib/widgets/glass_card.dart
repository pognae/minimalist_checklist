import 'dart:ui';

import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// BackdropFilter 블러 + 반투명 유리 카드.
class GlassCard extends StatelessWidget {
  const GlassCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.borderRadius = 24,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: AppTheme.glassBlurSigma,
          sigmaY: AppTheme.glassBlurSigma,
        ),
        child: Container(
          padding: padding,
          decoration: AppTheme.glassDecoration(borderRadius: borderRadius),
          child: child,
        ),
      ),
    );
  }
}
