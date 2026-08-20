import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Application color palette for GulfWant
/// Contains all static colors and gradient definitions used throughout the app
class Appcolors {
  Appcolors._(); // Private constructor to prevent instantiation

  // ==================== PRIMARY COLORS ====================

  /// Primary brand color - Green
  static const Color primary = Color(0xFF077D38);

  /// Secondary brand color - Light Green
  static const Color secondary = Color(0xFF0A9D46);

  // ==================== NEUTRAL COLORS ====================

  /// Pure white color
  static const Color white = Colors.white;

  /// White with 70% opacity
  static const Color white70 = Colors.white70;

  /// White with 54% opacity
  static const Color white54 = Colors.white54;

  /// White with 38% opacity
  static const Color white38 = Colors.white38;

  /// Pure black color
  static const Color black = Colors.black;

  /// Black with 26% opacity
  static const Color black26 = Colors.black26;

  /// Black with 45% opacity (commonly used for overlays)
  static const Color black45 = Colors.black45;

  /// Black with 54% opacity (commonly used for disabled states)
  static const Color black54 = Colors.black54;

  /// Black with 87% opacity (commonly used for primary text)
  static const Color black87 = Colors.black87;

  // ==================== ACCENT COLORS ====================

  /// Red accent for errors and destructive actions
  static const Color redAccent = Colors.redAccent;

  /// Yellow accent for highlights and warnings
  static const Color yellowAccent = Colors.yellowAccent;

  /// Amber color for caution states
  static const Color amber = Colors.amber;

  /// Blue accent for information states
  static const Color blueAccent = Colors.blueAccent;

  // ==================== TRANSPARENT COLORS ====================

  /// Fully transparent color
  static const Color transparent = Colors.transparent;

  // ==================== GRADIENT DEFINITIONS ====================

  /// Complete gradient color stops for the main app gradient
  static const List<Color> gradientColors = [
    primary,
    secondary,
    Color(0xFF0DB854),
    Color(0xFF2ECC71),
    Color(0xFF58D68D),
  ];

  /// Gradient stop positions for the main app gradient
  static const List<double> gradientStops = [0.0, 0.3, 0.6, 0.8, 1.0];

  /// Creates a LinearGradient using the app's primary gradient colors
  static LinearGradient get primaryGradient => const LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: gradientColors,
    stops: gradientStops,
  );

  /// Creates a LinearGradient with custom colors and optional configuration
  ///
  /// [colors] must contain at least 2 colors
  /// [begin] defaults to topLeft
  /// [end] defaults to bottomRight
  /// [stops] if provided, must match the length of [colors]
  static LinearGradient createGradient({
    required List<Color> colors,
    Alignment begin = Alignment.topLeft,
    Alignment end = Alignment.bottomRight,
    List<double>? stops,
  }) {
    assert(colors.length >= 2, 'Gradient must have at least 2 colors');
    assert(
    stops == null || stops.length == colors.length,
    'Stops must match colors length',
    );

    return LinearGradient(
      begin: begin,
      end: end,
      colors: colors,
      stops: stops,
    );
  }

  // ==================== UTILITY METHODS ====================

  /// Returns a color with the specified opacity
  ///
  /// [opacity] must be between 0.0 and 1.0
  static Color withOpacity(Color color, double opacity) {
    assert(
    opacity >= 0.0 && opacity <= 1.0,
    'Opacity must be between 0.0 and 1.0',
    );
    return color.withValues(alpha: opacity);
  }

  /// Validates if the gradient configuration is properly set up
  static bool validateGradient() {
    return gradientColors.length >= 2 && gradientStops.length == gradientColors.length;
  }
}

// ==================== EXTENSIONS ====================

/// Extension on Color to provide additional utility methods
/// for color manipulation commonly used in the GulfWant app
extension ColorExtension on Color {
  /// Returns a darker version of the color by the given amount (0.0 to 1.0)
  ///
  /// Example:
  /// ```dart
  /// Color darkerBlue = Colors.blue.darken(0.3);
  /// ```
  Color darken([double amount = 0.2]) {
    assert(amount >= 0.0 && amount <= 1.0, 'Amount must be between 0.0 and 1.0');
    final hsl = HSLColor.fromColor(this);
    final darkness = (hsl.lightness - amount).clamp(0.0, 1.0);
    return hsl.withLightness(darkness).toColor();
  }

  /// Returns a lighter version of the color by the given amount (0.0 to 1.0)
  ///
  /// Example:
  /// ```dart
  /// Color lighterBlue = Colors.blue.lighten(0.3);
  /// ```
  Color lighten([double amount = 0.2]) {
    assert(amount >= 0.0 && amount <= 1.0, 'Amount must be between 0.0 and 1.0');
    final hsl = HSLColor.fromColor(this);
    final lightness = (hsl.lightness + amount).clamp(0.0, 1.0);
    return hsl.withLightness(lightness).toColor();
  }

  /// Returns the complementary color (opposite on the color wheel)
  ///
  /// Example:
  /// ```dart
  /// Color complement = Colors.blue.complementary;
  /// ```
  Color get complementary {
    final hsl = HSLColor.fromColor(this);
    final complementaryHue = (hsl.hue + 180) % 360;
    return hsl.withHue(complementaryHue).toColor();
  }

  /// Calculates the contrast ratio between this color and another color
  ///
  /// Returns a value between 1.0 (no contrast) and 21.0 (maximum contrast)
  /// WCAG AA requires 4.5:1 for normal text and 3:1 for large text
  double contrastRatio(Color other) {
    final luminance1 = computeLuminance();
    final luminance2 = other.computeLuminance();
    final brightest = math.max(luminance1, luminance2);
    final darkest = math.min(luminance1, luminance2);
    return (brightest + 0.05) / (darkest + 0.05);
  }

  /// Returns true if white text would be readable on this background
  /// Based on WCAG AA contrast ratio of 4.5:1
  bool get shouldUseWhiteText {
    return contrastRatio(Colors.white) >= 4.5;
  }

  /// Returns true if black text would be readable on this background
  /// Based on WCAG AA contrast ratio of 4.5:1
  bool get shouldUseBlackText {
    return contrastRatio(Colors.black) >= 4.5;
  }

  /// Returns the appropriate text color (white or black) for this background
  Color get textColor {
    return shouldUseWhiteText ? Colors.white : Colors.black;
  }
}