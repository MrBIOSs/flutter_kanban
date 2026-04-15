import 'package:flutter/material.dart';

class AppTheme {
  AppTheme._();

  static const Color background = Color(0xFF121212);
  static const Color surface = Color(0xFF1E1E2D);
  static const Color surfaceHover = Color(0xFF2A2A3D);
  static const Color primary = Color(0xFF6366F1);
  static const Color primaryHover = Color(0xFF818CF8);
  static const Color accent = Color(0xFFEC4899);
  static const Color textPrimary = Color(0xFFF8FAFC);
  static const Color textSecondary = Color(0xFF94A3B8);
  static const Color textDisabled = Color(0xFF64748B);
  static const Color border = Color(0xFF334155);
  static const Color success = Color(0xFF22C55E);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFEF4444);

  static const Color cardBackground = Color(0xFF27273A);
  static const Color columnBackground = Color(0xFF1E1E2D);
  static const Color dragOverlay = Color(0x806366F1);
  static const Color placeholder = Color(0xFF334155);

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,

      scaffoldBackgroundColor: background,
      primaryColor: primary,
      colorScheme: const ColorScheme.dark(
        primary: primary,
        onPrimary: textPrimary,
        secondary: accent,
        onSecondary: textPrimary,
        surface: surface,
        onSurface: textPrimary,
        error: error,
        onError: textPrimary,
        outline: border
      ),

      textTheme: const TextTheme(
        headlineLarge: TextStyle(
          color: textPrimary, fontSize: 32, fontWeight: .w700, height: 1.2,
        ),
        headlineMedium: TextStyle(
          color: textPrimary, fontSize: 24, fontWeight: .w600, height: 1.3,
        ),
        headlineSmall: TextStyle(
          color: textPrimary, fontSize: 20, fontWeight: .w600, height: 1.4,
        ),

        bodyLarge: TextStyle(
          color: textPrimary, fontSize: 16, fontWeight: .w400, height: 1.5,
        ),
        bodyMedium: TextStyle(
          color: textSecondary, fontSize: 14, fontWeight: .w400, height: 1.5,
        ),
        bodySmall: TextStyle(
          color: textDisabled, fontSize: 12, fontWeight: .w400, height: 1.4,
        ),

        labelLarge: TextStyle(
          color: textPrimary, fontSize: 14, fontWeight: .w600, letterSpacing: 0.1,
        ),
        labelMedium: TextStyle(
          color: textDisabled, fontSize: 11, fontWeight: .w400, fontFamily: 'monospace',
        ),
      ),

      cardTheme: CardThemeData(
        color: cardBackground,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: .circular(12),
          side: const BorderSide(color: border),
        ),
        margin: const .all(8),
        clipBehavior: .antiAlias,
      ),

      canvasColor: columnBackground,
      dividerColor: border,
      dividerTheme: const DividerThemeData(
        color: border, thickness: 1, space: 0,
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: textPrimary,
          elevation: 0,
          padding: const .symmetric(horizontal: 20, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: .circular(8),
          ),
          textStyle: const TextStyle(fontWeight: .w600, fontSize: 14),
        ).copyWith(
          overlayColor: WidgetStateProperty.resolveWith<Color?>((states) {
            if (states.contains(WidgetState.hovered)) return primaryHover.withValues(alpha: 0.2);
            if (states.contains(WidgetState.pressed)) return primaryHover.withValues(alpha: 0.3);
            return null;
          }),
        ),
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surface,
        border: OutlineInputBorder(
          borderRadius: .circular(8),
          borderSide: const BorderSide(color: border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: .circular(8),
          borderSide: const BorderSide(color: border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: .circular(8),
          borderSide: const BorderSide(color: primary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: .circular(8),
          borderSide: const BorderSide(color: error),
        ),
        contentPadding: const .symmetric(horizontal: 16, vertical: 12),
        hintStyle: const TextStyle(color: textDisabled),
        labelStyle: const TextStyle(color: textSecondary),
      ),

      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: primary, strokeWidth: 3,
      ),

      snackBarTheme: SnackBarThemeData(
        backgroundColor: surface,
        contentTextStyle: const TextStyle(color: textPrimary),
        shape: RoundedRectangleBorder(borderRadius: .circular(8)),
        behavior: SnackBarBehavior.floating,
        elevation: 4,
      ),

      appBarTheme: const AppBarTheme(
        backgroundColor: surface,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: textPrimary, fontSize: 20, fontWeight: .w600,
        ),
        iconTheme: IconThemeData(color: textPrimary),
      ),

      iconTheme: const IconThemeData(color: textSecondary, size: 20),
      primaryIconTheme: const IconThemeData(color: primary, size: 20),

      platform: TargetPlatform.linux,

      visualDensity: VisualDensity.compact,
    );
  }

  static Color getCardBorderColor({required bool isDragging, required bool hasWarning}) {
    if (isDragging) return primary;
    if (hasWarning) return warning;
    return border;
  }

  static TextStyle getColumnTitleStyle({required bool isActive}) {
    return TextStyle(
      color: isActive ? textPrimary : textSecondary,
      fontWeight: isActive ? .w600 : .w500,
      fontSize: 16,
      height: 1.4,
    );
  }
}