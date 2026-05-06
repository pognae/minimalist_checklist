import 'package:flutter/material.dart';

/// Focus5 글로벌 스타일 가이드 (글래스모피즘 + 파스텔 그래디언트).
class AppTheme {
  AppTheme._();

  /// 배경 그래디언트 (유리 효과를 돋보이게 함)
  static const LinearGradient backgroundGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF74EBD5), Color(0xFF9FACE6)],
  );

  static const double glassBlurSigma = 10.0;

  /// 글래스모피즘 카드 스타일
  static BoxDecoration glassDecoration({double borderRadius = 24}) =>
      BoxDecoration(
        color: Colors.white.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(borderRadius),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.4),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      );

  /// Inter/Pretendard 계열에 가깝게 — 시스템 산세리프 + 타이트한 자간.
  static TextStyle titleStyle(BuildContext context) => const TextStyle(
        color: Color(0xFF2D3436),
        fontSize: 18,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.5,
      );

  static TextStyle bodyStyle(BuildContext context) => const TextStyle(
        color: Color(0xFF2D3436),
        fontSize: 16,
        fontWeight: FontWeight.w500,
        letterSpacing: -0.3,
      );

  static TextStyle captionStyle(BuildContext context) => const TextStyle(
        color: Color(0xFF636E72),
        fontSize: 13,
        fontWeight: FontWeight.w500,
      );

  static ThemeData materialTheme() {
    const seed = Color(0xFF2D3436);
    final base = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: seed,
        brightness: Brightness.light,
      ),
      scaffoldBackgroundColor: Colors.transparent,
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white.withValues(alpha: 0.35),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide(
            color: Colors.white.withValues(alpha: 0.5),
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide(
            color: Colors.white.withValues(alpha: 0.45),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: Colors.white, width: 1.5),
        ),
      ),
    );
    return base.copyWith(
      textTheme: base.textTheme.apply(
        fontFamily: base.textTheme.bodyMedium?.fontFamily,
      ),
    );
  }
}
