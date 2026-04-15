import 'package:flutter/material.dart';

/// Design tokens for the Kawn product surface.
abstract final class KawnTokens {
  static const Color background = Color(0xFFF7F7F7);
  static const Color primary = Color(0xFFFF7A1A);
  static const Color textPrimary = Color(0xFF1C1C1C);
  static const Color textSecondary = Color(0xFF7A7A7A);
  static const Color card = Color(0xFFFFFFFF);
  static const Color borderSubtle = Color(0x14000000);

  static const double radiusSm = 16;
  static const double radiusMd = 18;
  static const double radiusLg = 20;

  static const double spaceXs = 6;
  static const double spaceSm = 10;
  static const double spaceMd = 16;
  static const double spaceLg = 22;
  static const double spaceXl = 28;

  /// Max width for content on large screens (tablet / desktop web).
  static const double maxContentWidth = 920;

  static List<BoxShadow> cardShadow(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    if (isDark) return const [];
    return [
      BoxShadow(
        color: Colors.black.withValues(alpha: 0.045),
        blurRadius: 24,
        offset: const Offset(0, 8),
        spreadRadius: -4,
      ),
      BoxShadow(
        color: Colors.black.withValues(alpha: 0.025),
        blurRadius: 6,
        offset: const Offset(0, 2),
      ),
    ];
  }
}
