// ignore: deprecated_member_use
import 'package:flutter/material.dart';

/// Central place for the light and dark themes.
///
/// Both themes are generated from one seed colour, then a small number of
/// surfaces are tuned by hand so the portfolio feels modern and airy in light
/// mode and deep and premium in dark mode.
class AppTheme {
  // Private constructor: this class only holds static configuration.
  AppTheme._();

  /// The accent colour used to generate both colour schemes.
  static const Color seedColor = Color(0xFF6366F1);

  // Shared shape and sizing values keep the design consistent.
  static const double cardRadius = 24;
  static const double smallRadius = 16;
  static const double pillRadius = 999;
  static const double maxContentWidth = 1150;

  static final ThemeData light = _buildTheme(Brightness.light);
  static final ThemeData dark = _buildTheme(Brightness.dark);

  /// The soft gradient painted behind the whole screen.
  static List<Color> backgroundGradient(Brightness brightness) {
    if (brightness == Brightness.dark) {
      return const [Color(0xFF070A12), Color(0xFF0B1120), Color(0xFF0B101C)];
    }
    return const [Color(0xFFF8FAFF), Color(0xFFF1F3FF), Color(0xFFEDF8FF)];
  }

  /// Large, blurred colour blobs used to add depth to the background.
  static Color glowPrimary(Brightness brightness) {
    return brightness == Brightness.dark
        ? const Color(0xFF6366F1).withValues(alpha: 0.32)
        : const Color(0xFF818CF8).withValues(alpha: 0.18);
  }

  static Color glowSecondary(Brightness brightness) {
    return brightness == Brightness.dark
        ? const Color(0xFF22D3EE).withValues(alpha: 0.20)
        : const Color(0xFF22D3EE).withValues(alpha: 0.14);
  }

  /// The gradient used by the hero and intro cards.
  static List<Color> cardGradient(Brightness brightness) {
    if (brightness == Brightness.dark) {
      return const [Color(0xFF151C2D), Color(0xFF0F1421)];
    }
    return const [Colors.white, Color(0xFFF4F5FF)];
  }

  static ThemeData _buildTheme(Brightness brightness) {
    final bool isDark = brightness == Brightness.dark;
    final ColorScheme generated = ColorScheme.fromSeed(
      seedColor: seedColor,
      brightness: brightness,
    );

    final ColorScheme colorScheme = generated.copyWith(
      primary: isDark ? const Color(0xFF9DA5FF) : const Color(0xFF4F46E5),
      onPrimary: isDark ? const Color(0xFF11142A) : Colors.white,
      secondary: isDark ? const Color(0xFF5EEAD4) : const Color(0xFF0D9488),
      onSecondary: isDark ? const Color(0xFF06201D) : Colors.white,
      tertiary: isDark ? const Color(0xFFF9A8D4) : const Color(0xFFDB2777),
      onTertiary: isDark ? const Color(0xFF2A0A1A) : Colors.white,
      surface: isDark ? const Color(0xFF0A0E18) : const Color(0xFFF6F7FC),
      surfaceContainerLowest: isDark
          ? const Color(0xFF070A11)
          : const Color(0xFFFFFFFF),
      surfaceContainerLow: isDark
          ? const Color(0xFF111726)
          : const Color(0xFFFFFFFF),
      surfaceContainer: isDark
          ? const Color(0xFF151C2C)
          : const Color(0xFFF1F3FA),
      surfaceContainerHigh: isDark
          ? const Color(0xFF1A2335)
          : const Color(0xFFEAEDF7),
      surfaceContainerHighest: isDark
          ? const Color(0xFF222C42)
          : const Color(0xFFE2E6F1),
      outlineVariant: isDark
          ? const Color(0xFF27324B)
          : const Color(0xFFE3E7F1),
    );

    final ThemeData base = ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
    );

    // A consistent, readable typography scale for both themes.
    final TextTheme textTheme = base.textTheme.copyWith(
      displaySmall: base.textTheme.displaySmall?.copyWith(
        fontWeight: FontWeight.w800,
        letterSpacing: -1.4,
        height: 1.05,
      ),
      headlineMedium: base.textTheme.headlineMedium?.copyWith(
        fontWeight: FontWeight.w800,
        letterSpacing: -0.8,
        height: 1.1,
      ),
      headlineSmall: base.textTheme.headlineSmall?.copyWith(
        fontWeight: FontWeight.w700,
        letterSpacing: -0.4,
      ),
      titleLarge: base.textTheme.titleLarge?.copyWith(
        fontWeight: FontWeight.w700,
        letterSpacing: -0.3,
      ),
      titleMedium: base.textTheme.titleMedium?.copyWith(
        fontWeight: FontWeight.w600,
      ),
      bodyLarge: base.textTheme.bodyLarge?.copyWith(height: 1.7, fontSize: 16),
      bodyMedium: base.textTheme.bodyMedium?.copyWith(height: 1.6),
      labelLarge: base.textTheme.labelLarge?.copyWith(
        fontWeight: FontWeight.w600,
        letterSpacing: 0.1,
      ),
      labelMedium: base.textTheme.labelMedium?.copyWith(
        fontWeight: FontWeight.w600,
      ),
      labelSmall: base.textTheme.labelSmall?.copyWith(
        fontWeight: FontWeight.w700,
        letterSpacing: 1.2,
      ),
    );

    return base.copyWith(
      textTheme: textTheme,
      scaffoldBackgroundColor: colorScheme.surface,
      appBarTheme: AppBarThemeData(
        backgroundColor: Colors.transparent,
        foregroundColor: colorScheme.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: textTheme.titleMedium?.copyWith(
          color: colorScheme.onSurface,
        ),
      ),
      cardTheme: CardThemeData(
        color: colorScheme.surfaceContainerLow,
        surfaceTintColor: Colors.transparent,
        shadowColor: colorScheme.shadow,
        elevation: 0,
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(cardRadius),
          side: BorderSide(color: colorScheme.outlineVariant),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(0, 48),
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: textTheme.labelLarge,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(0, 48),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          side: BorderSide(color: colorScheme.outlineVariant),
          textStyle: textTheme.labelLarge,
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          minimumSize: const Size(48, 48),
          shape: const CircleBorder(),
        ),
      ),
      iconTheme: IconThemeData(color: colorScheme.onSurfaceVariant),
      dividerTheme: DividerThemeData(color: colorScheme.outlineVariant),
      visualDensity: VisualDensity.standard,
    );
  }
}
