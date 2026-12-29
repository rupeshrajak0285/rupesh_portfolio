import 'package:flutter/material.dart';

/// Near-black surfaces with one amber accent.
class AppColors {
  AppColors._();

  static const Color background = Color(0xFF09090B);
  static const Color surface = Color(0xFF111114);
  static const Color surfaceElevated = Color(0xFF1A1A1F);
  static const Color border = Color(0xFF26262C);
  static const Color borderStrong = Color(0xFF3A3A42);

  static const Color primary = Color(0xFFF5B83D);
  static const Color secondary = Color(0xFFFCD34D);

  /// Text and icons on top of [primary].
  static const Color onPrimary = Color(0xFF1A1204);
  static const Color navy = Color(0xFFC98A1B);
  static const Color accent = Color(0xFF2DD4BF);
  static const Color success = Color(0xFF34D399);
  static const Color warning = Color(0xFFFFC857);
  static const Color pink = Color(0xFFFF6BCB);

  static const Color textPrimary = Color(0xFFFAFAFA);
  static const Color textSecondary = Color(0xFFB3B3BD);
  static const Color textMuted = Color(0xFF85858F);

  // Syntax colours (One Dark inspired)
  static const Color codeKeyword = Color(0xFFC678DD);
  static const Color codeType = Color(0xFFE5C07B);
  static const Color codeString = Color(0xFF98C379);
  static const Color codeComment = Color(0xFF5C6370);
  static const Color codeFunction = Color(0xFF61AFEF);
  static const Color codeNumber = Color(0xFFD19A66);
  static const Color codeText = Color(0xFFABB2BF);

  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFFFCD34D), Color(0xFFF5B83D)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient heroGradient = LinearGradient(
    colors: [Color(0xFFF5B83D), Color(0xFFFCD34D)],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  static const LinearGradient cardGradient = LinearGradient(
    colors: [surface, surface],
  );
}
