import 'package:flutter/material.dart';

import 'tokens.dart';

/// One builder, two palettes. A rule added here cannot drift between
/// modes, because there is one place to add it.
class HctTheme {
  static ThemeData light() => _build(HctPalette.light, Brightness.light);

  static ThemeData dark() => _build(HctPalette.dark, Brightness.dark);

  static ThemeData _build(HctPalette p, Brightness brightness) {
    final base = ThemeData(
      useMaterial3: true,
      brightness: brightness,
      fontFamily: 'IBM Plex Sans Arabic',
      colorScheme: ColorScheme.fromSeed(
        seedColor: p.primary,
        brightness: brightness,
      ).copyWith(
        primary: p.primary,
        onPrimary: p.onPrimary,
        surface: p.background,
        error: p.danger,
      ),
      extensions: [p],
    );

    return base.copyWith(
      scaffoldBackgroundColor: p.background,
      canvasColor: p.surface,
      dividerColor: p.border,
      textTheme: base.textTheme.apply(
        bodyColor: p.text,
        displayColor: p.text,
      ),
      iconTheme: IconThemeData(color: p.muted),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size.fromHeight(HctTokens.control),
          backgroundColor: p.primary,
          foregroundColor: p.onPrimary,
          textStyle: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(HctTokens.radius),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: p.surface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(HctTokens.radius),
          borderSide: BorderSide(color: p.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(HctTokens.radius),
          borderSide: BorderSide(color: p.border),
        ),
      ),
      cardTheme: CardThemeData(
        color: p.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(HctTokens.radiusCard),
          side: BorderSide(color: p.border),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: p.raised,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(HctTokens.radiusCard),
        ),
      ),
    );
  }
}
