import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:finova/core/theme/finova_semantic_colors.dart';
import 'package:finova/core/utils/constants.dart';

class AppTheme {
  const AppTheme._();

  static ThemeData get lightTheme => _buildTheme(Brightness.light);
  static ThemeData get darkTheme => _buildTheme(Brightness.dark);

  static ThemeData _buildTheme(Brightness brightness) {
    final bool isDark = brightness == Brightness.dark;

    final ColorScheme colorScheme = _buildColorScheme(brightness);
    final TextTheme textTheme = _buildTextTheme(brightness, colorScheme);
    final Color scaffoldBackgroundColor =
        isDark ? AppColors.darkBackground : AppColors.lightBackground;

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      extensions: <ThemeExtension<dynamic>>[
        FinovaSemanticColors.fallback(brightness),
      ],
      scaffoldBackgroundColor: scaffoldBackgroundColor,
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        elevation: 0,
        centerTitle: false,
        scrolledUnderElevation: 0,
        backgroundColor: scaffoldBackgroundColor,
        surfaceTintColor: Colors.transparent,
        foregroundColor: colorScheme.onSurface,
        titleTextStyle: textTheme.titleLarge,
      ),
      cardTheme: CardThemeData(
        color: colorScheme.surface,
        elevation: 0,
        margin: const EdgeInsets.all(AppSpacing.sm),
        shadowColor: AppColors.textLight.withValues(alpha: isDark ? 0.0 : 0.08),
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.card),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: colorScheme.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        indicatorColor: colorScheme.primary.withValues(alpha: 0.14),
        iconTheme: WidgetStateProperty.resolveWith<IconThemeData>((
          Set<WidgetState> states,
        ) {
          final bool selected = states.contains(WidgetState.selected);
          return IconThemeData(
            color:
                selected
                    ? colorScheme.primary
                    : colorScheme.onSurface.withValues(alpha: 0.6),
          );
        }),
        labelTextStyle: WidgetStateProperty.resolveWith<TextStyle>((
          Set<WidgetState> states,
        ) {
          final bool selected = states.contains(WidgetState.selected);
          return textTheme.labelMedium!.copyWith(
            color:
                selected
                    ? colorScheme.primary
                    : colorScheme.onSurface.withValues(alpha: 0.72),
            fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
          );
        }),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        elevation: 0,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: colorScheme.primary,
        unselectedItemColor: colorScheme.onSurface.withValues(alpha: 0.55),
        backgroundColor: colorScheme.surface,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          elevation: 0,
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.button),
          ),
          minimumSize: const Size.fromHeight(52),
          textStyle: textTheme.labelLarge,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: colorScheme.onSurface,
          side: BorderSide(color: colorScheme.outline.withValues(alpha: 0.6)),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.button),
          ),
          minimumSize: const Size.fromHeight(52),
          textStyle: textTheme.labelLarge,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colorScheme.surface,
        hintStyle: textTheme.bodyMedium?.copyWith(
          color: colorScheme.onSurface.withValues(alpha: 0.55),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.md,
        ),
        border: _buildInputBorder(colorScheme.outline.withValues(alpha: 0.2)),
        enabledBorder: _buildInputBorder(
          colorScheme.outline.withValues(alpha: 0.2),
        ),
        focusedBorder: _buildInputBorder(colorScheme.primary),
      ),
      dividerTheme: DividerThemeData(
        color: colorScheme.outlineVariant.withValues(alpha: 0.45),
        thickness: 1,
      ),
      visualDensity: VisualDensity.adaptivePlatformDensity,
    );
  }

  static ColorScheme _buildColorScheme(Brightness brightness) {
    final bool isDark = brightness == Brightness.dark;
    final Color surface =
        isDark ? AppColors.darkSurface : AppColors.lightSurface;
    final Color onSurface = isDark ? AppColors.textDark : AppColors.textLight;

    final ColorScheme base = ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      brightness: brightness,
    );

    return base.copyWith(
      primary: AppColors.primary,
      onPrimary: AppColors.textDark,
      secondary: AppColors.primary,
      onSecondary: AppColors.textDark,
      tertiary: AppColors.warning,
      onTertiary: AppColors.textDark,
      error: AppColors.loss,
      onError: AppColors.textDark,
      surface: surface,
      onSurface: onSurface,
      surfaceContainerLowest: surface,
      surfaceContainerLow: surface,
      surfaceContainer: surface,
      surfaceContainerHigh:
          isDark
              ? AppColors.darkSurface.withValues(alpha: 0.94)
              : AppColors.lightSurface,
      surfaceContainerHighest:
          isDark
              ? AppColors.darkSurface.withValues(alpha: 0.88)
              : const Color(0xFFF7F9FD),
      outline: onSurface.withValues(alpha: isDark ? 0.26 : 0.2),
      outlineVariant: onSurface.withValues(alpha: isDark ? 0.18 : 0.14),
    );
  }

  static TextTheme _buildTextTheme(
    Brightness brightness,
    ColorScheme colorScheme,
  ) {
    final TextTheme base =
        ThemeData(useMaterial3: true, brightness: brightness).textTheme;

    return GoogleFonts.manropeTextTheme(base)
        .copyWith(
          displaySmall: GoogleFonts.manrope(
            fontSize: 36,
            height: 1.2,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.3,
          ),
          headlineSmall: GoogleFonts.manrope(
            fontSize: 24,
            height: 1.25,
            fontWeight: FontWeight.w700,
          ),
          titleLarge: GoogleFonts.manrope(
            fontSize: 22,
            height: 1.3,
            fontWeight: FontWeight.w700,
          ),
          titleMedium: GoogleFonts.manrope(
            fontSize: 16,
            height: 1.35,
            fontWeight: FontWeight.w600,
          ),
          bodyLarge: GoogleFonts.manrope(
            fontSize: 16,
            height: 1.45,
            fontWeight: FontWeight.w500,
          ),
          bodyMedium: GoogleFonts.manrope(
            fontSize: 14,
            height: 1.45,
            fontWeight: FontWeight.w500,
          ),
          labelLarge: GoogleFonts.manrope(
            fontSize: 14,
            height: 1.2,
            fontWeight: FontWeight.w700,
          ),
        )
        .apply(
          bodyColor: colorScheme.onSurface,
          displayColor: colorScheme.onSurface,
        );
  }

  static OutlineInputBorder _buildInputBorder(Color color) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppRadius.button),
      borderSide: BorderSide(color: color, width: 1.1),
    );
  }
}
