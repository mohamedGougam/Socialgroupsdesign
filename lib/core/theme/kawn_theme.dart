import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'kawn_tokens.dart';

abstract final class KawnTheme {
  static ThemeData get light {
    const scheme = ColorScheme.light(
      primary: KawnTokens.primary,
      onPrimary: Colors.white,
      surface: KawnTokens.background,
      onSurface: KawnTokens.textPrimary,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: scheme,
      scaffoldBackgroundColor: KawnTokens.background,
      splashColor: KawnTokens.primary.withValues(alpha: 0.12),
      highlightColor: KawnTokens.primary.withValues(alpha: 0.08),
      appBarTheme: const AppBarTheme(
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: KawnTokens.textPrimary,
        systemOverlayStyle: SystemUiOverlayStyle.dark,
        centerTitle: false,
      ),
      textTheme: _textTheme,
      dividerTheme: const DividerThemeData(
        color: KawnTokens.borderSubtle,
        thickness: 1,
        space: 1,
      ),
      chipTheme: ChipThemeData(
        backgroundColor: KawnTokens.card,
        selectedColor: KawnTokens.primary.withValues(alpha: 0.14),
        disabledColor: KawnTokens.card,
        labelStyle: _textTheme.bodyMedium,
        secondaryLabelStyle: _textTheme.bodyMedium,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 0),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(KawnTokens.radiusLg),
          side: const BorderSide(color: KawnTokens.borderSubtle),
        ),
      ),
    );
  }

  static TextTheme get _textTheme {
    return const TextTheme(
      headlineMedium: TextStyle(
        fontSize: 28,
        height: 1.15,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.6,
        color: KawnTokens.textPrimary,
      ),
      titleLarge: TextStyle(
        fontSize: 18,
        height: 1.25,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.2,
        color: KawnTokens.textPrimary,
      ),
      titleMedium: TextStyle(
        fontSize: 16,
        height: 1.3,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.1,
        color: KawnTokens.textPrimary,
      ),
      bodyLarge: TextStyle(
        fontSize: 16,
        height: 1.35,
        fontWeight: FontWeight.w500,
        color: KawnTokens.textPrimary,
      ),
      bodyMedium: TextStyle(
        fontSize: 14,
        height: 1.35,
        fontWeight: FontWeight.w500,
        color: KawnTokens.textPrimary,
      ),
      bodySmall: TextStyle(
        fontSize: 13,
        height: 1.35,
        fontWeight: FontWeight.w500,
        color: KawnTokens.textSecondary,
      ),
      labelLarge: TextStyle(
        fontSize: 13,
        height: 1.2,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.1,
        color: KawnTokens.textPrimary,
      ),
    );
  }
}
