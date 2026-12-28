import 'package:flutter/material.dart';

/// The only file in the app that names a colour.
///
/// Light values come from the approved prototype where it differs from
/// the design system: the page is a soft blue-white and the primary is
/// the brighter blue the prototype actually uses.
@immutable
class HctPalette extends ThemeExtension<HctPalette> {
  const HctPalette({
    required this.primary,
    required this.primaryHover,
    required this.primaryTint,
    required this.onPrimary,
    required this.success,
    required this.successTint,
    required this.warning,
    required this.danger,
    required this.info,
    required this.infoTint,
    required this.background,
    required this.surface,
    required this.raised,
    required this.border,
    required this.text,
    required this.muted,
  });

  final Color primary;
  final Color primaryHover;
  final Color primaryTint;
  final Color onPrimary;
  final Color success;
  final Color successTint;
  final Color warning;
  final Color danger;
  final Color info;
  final Color infoTint;
  final Color background;
  final Color surface;
  final Color raised;
  final Color border;
  final Color text;
  final Color muted;

  static const light = HctPalette(
    primary: Color(0xFF1D4ED8),
    primaryHover: Color(0xFF1E40AF),
    primaryTint: Color(0xFFE7EDFC),
    onPrimary: Color(0xFFFFFFFF),
    success: Color(0xFF15803D),
    successTint: Color(0xFFDCFCE7),
    warning: Color(0xFFB45309),
    danger: Color(0xFFB91C1C),
    info: Color(0xFF0369A1),
    infoTint: Color(0xFFE0F2FE),
    background: Color(0xFFF5F8FC),
    surface: Color(0xFFFFFFFF),
    raised: Color(0xFFF1F5F9),
    border: Color(0xFFD9E5F6),
    text: Color(0xFF0F172A),
    muted: Color(0xFF475569),
  );

  /// Same hues, roles inverted. Ratios are measured, not guessed.
  static const dark = HctPalette(
    primary: Color(0xFF9DBBFF),
    primaryHover: Color(0xFFB7CEFF),
    primaryTint: Color(0xFF1B2A4A),
    onPrimary: Color(0xFF101A2C),
    success: Color(0xFF4ADE80),
    successTint: Color(0xFF14301F),
    warning: Color(0xFFFBBF24),
    danger: Color(0xFFF87171),
    info: Color(0xFF60A5FA),
    infoTint: Color(0xFF122437),
    background: Color(0xFF0B1220),
    surface: Color(0xFF161F31),
    raised: Color(0xFF1E2A40),
    border: Color(0xFF33415C),
    text: Color(0xFFE8EDF6),
    muted: Color(0xFFA7B2C6),
  );

  @override
  HctPalette copyWith() => this;

  @override
  HctPalette lerp(HctPalette? other, double t) =>
      t < 0.5 ? this : (other ?? this);
}

extension HctColors on BuildContext {
  HctPalette get colors => Theme.of(this).extension<HctPalette>()!;
}

/// Geometry and type. Identical in both modes.
abstract final class HctTokens {
  static const radius = 12.0;
  static const radiusSmall = 10.0;
  static const radiusCard = 20.0;
  static const control = 44.0;
  static const controlSmall = 36.0;
  static const row = 52.0;
  static const pageTitle = 24.0;
  static const sectionTitle = 18.0;
  static const body = 16.0;
  static const label = 14.0;
  static const note = 13.0;
  static const kpi = 30.0;
  static const gap = 8.0;
  static const pagePadding = 16.0;
  static const tabBarHeight = 64.0;
  static const archWidth = 56.0;
  static const archHeight = 44.0;
}
