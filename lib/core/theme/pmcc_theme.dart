import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'pmcc_colors.dart';

final themeModeProvider = StateProvider<ThemeMode>((ref) => ThemeMode.system);

class PMCCTypography {
  PMCCTypography._();

  // Scripture text style using Lora font
  static TextStyle scripture({
    double fontSize = 16,
    FontWeight fontWeight = FontWeight.normal,
    Color? color,
    double height = 1.6,
  }) {
    return GoogleFonts.lora(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color ?? PMCCColors.textBody,
      height: height,
    );
  }

  // Inspirational heading style using Playfair Display font
  static TextStyle inspirational({
    double fontSize = 24,
    FontWeight fontWeight = FontWeight.bold,
    Color? color,
    double height = 1.3,
  }) {
    return GoogleFonts.playfairDisplay(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color ?? PMCCColors.deepAubergine,
      height: height,
    );
  }
}

class PMCCTheme {
  PMCCTheme._();

  static TextTheme _buildTextTheme(Color primaryTextColor, Color bodyTextColor, Color secondaryTextColor) {
    final baseTextTheme = GoogleFonts.interTextTheme();
    final headingFont = GoogleFonts.plusJakartaSansTextTheme();

    return baseTextTheme.copyWith(
      displayLarge: headingFont.displayLarge?.copyWith(color: primaryTextColor, fontWeight: FontWeight.bold),
      displayMedium: headingFont.displayMedium?.copyWith(color: primaryTextColor, fontWeight: FontWeight.bold),
      displaySmall: headingFont.displaySmall?.copyWith(color: primaryTextColor, fontWeight: FontWeight.w600),
      headlineLarge: headingFont.headlineLarge?.copyWith(color: primaryTextColor, fontWeight: FontWeight.bold),
      headlineMedium: headingFont.headlineMedium?.copyWith(color: primaryTextColor, fontWeight: FontWeight.w700),
      headlineSmall: headingFont.headlineSmall?.copyWith(color: primaryTextColor, fontWeight: FontWeight.w600),
      titleLarge: headingFont.titleLarge?.copyWith(color: primaryTextColor, fontWeight: FontWeight.w600),
      titleMedium: headingFont.titleMedium?.copyWith(color: primaryTextColor, fontWeight: FontWeight.w600),
      titleSmall: headingFont.titleSmall?.copyWith(color: secondaryTextColor, fontWeight: FontWeight.w500),
      bodyLarge: baseTextTheme.bodyLarge?.copyWith(color: bodyTextColor),
      bodyMedium: baseTextTheme.bodyMedium?.copyWith(color: bodyTextColor),
      bodySmall: baseTextTheme.bodySmall?.copyWith(color: secondaryTextColor),
      labelLarge: baseTextTheme.labelLarge?.copyWith(color: PMCCColors.cleanWhite, fontWeight: FontWeight.w600),
      labelMedium: baseTextTheme.labelMedium?.copyWith(color: secondaryTextColor, fontWeight: FontWeight.w500),
      labelSmall: baseTextTheme.labelSmall?.copyWith(color: secondaryTextColor),
    );
  }

  static ThemeData get lightTheme {
    final textTheme = _buildTextTheme(
      PMCCColors.textPrimary,
      PMCCColors.textBody,
      PMCCColors.textSecondary,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      primaryColor: PMCCColors.deepAubergine,
      scaffoldBackgroundColor: Colors.transparent,
      colorScheme: const ColorScheme.light(
        primary: PMCCColors.deepAubergine,
        onPrimary: PMCCColors.cleanWhite,
        primaryContainer: PMCCColors.softLavender,
        onPrimaryContainer: PMCCColors.deepAubergine,
        secondary: PMCCColors.royalMagenta,
        onSecondary: PMCCColors.cleanWhite,
        secondaryContainer: PMCCColors.paleLavender,
        onSecondaryContainer: PMCCColors.deepAubergine,
        tertiary: PMCCColors.warmGold,
        onTertiary: PMCCColors.deepAubergine,
        error: PMCCColors.red,
        onError: PMCCColors.cleanWhite,
        surface: PMCCColors.cleanWhite,
        onSurface: PMCCColors.textPrimary,
        surfaceContainerHighest: PMCCColors.paleLavender,
        onSurfaceVariant: PMCCColors.textSecondary,
        outline: PMCCColors.borderLight,
        outlineVariant: PMCCColors.borderLightEmphasis,
      ),
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: PMCCColors.deepAubergine,
        foregroundColor: PMCCColors.cleanWhite,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: GoogleFonts.plusJakartaSans(
          color: PMCCColors.cleanWhite,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: PMCCColors.deepAubergine,
        indicatorColor: PMCCColors.royalMagenta,
        indicatorShape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final isSelected = states.contains(WidgetState.selected);
          return TextStyle(
            fontSize: 12,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
            color: isSelected ? PMCCColors.warmGold : PMCCColors.cleanWhite.withValues(alpha: 0.85),
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final isSelected = states.contains(WidgetState.selected);
          return IconThemeData(
            size: 24,
            color: isSelected ? PMCCColors.warmGold : PMCCColors.cleanWhite.withValues(alpha: 0.85),
          );
        }),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: PMCCColors.deepAubergine,
        selectedItemColor: PMCCColors.warmGold,
        unselectedItemColor: PMCCColors.cleanWhite.withValues(alpha: 0.85),
        elevation: 8,
        type: BottomNavigationBarType.fixed,
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
        unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.normal, fontSize: 12),
      ),
      cardTheme: const CardThemeData(
        color: Color(0xF0FFFFFF),
        elevation: 2,
        shadowColor: Color(0x14240A3C),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.zero,
          side: BorderSide.none,
        ),
      ),
      chipTheme: const ChipThemeData(
        backgroundColor: Color(0xEBEEECF8),
        disabledColor: PMCCColors.paleLavender,
        selectedColor: PMCCColors.deepAubergine,
        secondarySelectedColor: PMCCColors.royalMagenta,
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        labelStyle: TextStyle(color: PMCCColors.deepAubergine, fontWeight: FontWeight.w600),
        secondaryLabelStyle: TextStyle(color: PMCCColors.cleanWhite, fontWeight: FontWeight.w600),
        brightness: Brightness.light,
        side: BorderSide.none,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: const Color(0xF0FFFFFF),
        elevation: 8,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.zero,
          side: BorderSide.none,
        ),
        titleTextStyle: GoogleFonts.plusJakartaSans(
          color: PMCCColors.deepAubergine,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
        contentTextStyle: GoogleFonts.inter(
          color: PMCCColors.textBody,
          fontSize: 15,
        ),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: Color(0xF0FFFFFF),
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.zero,
          side: BorderSide.none,
        ),
      ),
      drawerTheme: const DrawerThemeData(
        backgroundColor: Color(0xEE240A3C),
        elevation: 16,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.zero,
          side: BorderSide.none,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: PMCCColors.deepAubergine,
          foregroundColor: PMCCColors.cleanWhite,
          elevation: 2,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.zero,
          ),
          textStyle: GoogleFonts.inter(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: PMCCColors.cleanWhite,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: PMCCColors.deepAubergine,
          side: const BorderSide(color: PMCCColors.borderLightEmphasis, width: 1.5),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.zero,
          ),
          textStyle: GoogleFonts.inter(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: PMCCColors.deepAubergine,
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: PMCCColors.royalMagenta,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.zero,
          ),
          textStyle: GoogleFonts.inter(
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      inputDecorationTheme: const InputDecorationTheme(
        filled: true,
        fillColor: Color(0x4DF5F3FA),
        labelStyle: TextStyle(color: PMCCColors.textSecondary),
        hintStyle: TextStyle(color: PMCCColors.textSecondary),
        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.zero,
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.zero,
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.zero,
          borderSide: BorderSide(color: PMCCColors.royalMagenta, width: 2.0),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.zero,
          borderSide: BorderSide(color: PMCCColors.red, width: 1.5),
        ),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: PMCCColors.warmGold,
        foregroundColor: PMCCColors.deepAubergine,
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      ),
    );
  }

  static ThemeData get darkTheme {
    final textTheme = _buildTextTheme(
      PMCCColors.textOnDark,
      PMCCColors.textOnDark,
      PMCCColors.textSubtleDark,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      primaryColor: PMCCColors.deepAubergine,
      scaffoldBackgroundColor: Colors.transparent,
      colorScheme: const ColorScheme.dark(
        primary: PMCCColors.deepAubergine,
        onPrimary: PMCCColors.cleanWhite,
        primaryContainer: PMCCColors.darkCard,
        onPrimaryContainer: PMCCColors.textSubtleDark,
        secondary: PMCCColors.royalMagenta,
        onSecondary: PMCCColors.cleanWhite,
        secondaryContainer: PMCCColors.deepAubergine,
        onSecondaryContainer: PMCCColors.textSubtleDark,
        tertiary: PMCCColors.warmGold,
        onTertiary: PMCCColors.deepAubergine,
        error: PMCCColors.red,
        onError: PMCCColors.cleanWhite,
        surface: PMCCColors.darkSurface,
        onSurface: PMCCColors.textOnDark,
        surfaceContainerHighest: PMCCColors.darkCard,
        onSurfaceVariant: PMCCColors.textSubtleDark,
        outline: PMCCColors.borderDark,
        outlineVariant: PMCCColors.borderDarkEmphasis,
      ),
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: PMCCColors.deepAubergine,
        foregroundColor: PMCCColors.cleanWhite,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: GoogleFonts.plusJakartaSans(
          color: PMCCColors.cleanWhite,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: PMCCColors.deepAubergine,
        indicatorColor: PMCCColors.royalMagenta,
        indicatorShape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final isSelected = states.contains(WidgetState.selected);
          return TextStyle(
            fontSize: 12,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
            color: isSelected ? PMCCColors.warmGold : PMCCColors.textSubtleDark,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final isSelected = states.contains(WidgetState.selected);
          return IconThemeData(
            size: 24,
            color: isSelected ? PMCCColors.warmGold : PMCCColors.textSubtleDark,
          );
        }),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: PMCCColors.deepAubergine,
        selectedItemColor: PMCCColors.warmGold,
        unselectedItemColor: PMCCColors.textSubtleDark,
        elevation: 8,
        type: BottomNavigationBarType.fixed,
        selectedLabelStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
        unselectedLabelStyle: TextStyle(fontWeight: FontWeight.normal, fontSize: 12),
      ),
      cardTheme: const CardThemeData(
        color: Color(0xEE240A3C),
        elevation: 2,
        shadowColor: Color(0x4D000000),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.zero,
          side: BorderSide.none,
        ),
      ),
      chipTheme: const ChipThemeData(
        backgroundColor: Color(0xEA1B072D),
        disabledColor: PMCCColors.darkBackground,
        selectedColor: PMCCColors.royalMagenta,
        secondarySelectedColor: PMCCColors.deepAubergine,
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        labelStyle: TextStyle(color: PMCCColors.cleanWhite, fontWeight: FontWeight.w600),
        secondaryLabelStyle: TextStyle(color: PMCCColors.softLavender, fontWeight: FontWeight.w600),
        brightness: Brightness.dark,
        side: BorderSide.none,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: const Color(0xEE240A3C),
        elevation: 8,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.zero,
          side: BorderSide.none,
        ),
        titleTextStyle: GoogleFonts.plusJakartaSans(
          color: PMCCColors.cleanWhite,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
        contentTextStyle: GoogleFonts.inter(
          color: PMCCColors.softLavender,
          fontSize: 15,
        ),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: Color(0xEE240A3C),
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.zero,
          side: BorderSide.none,
        ),
      ),
      drawerTheme: const DrawerThemeData(
        backgroundColor: Color(0xEE240A3C),
        elevation: 16,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.zero,
          side: BorderSide.none,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: PMCCColors.royalMagenta,
          foregroundColor: PMCCColors.cleanWhite,
          elevation: 2,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.zero,
          ),
          textStyle: GoogleFonts.inter(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: PMCCColors.cleanWhite,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: PMCCColors.cleanWhite,
          side: const BorderSide(color: PMCCColors.borderLightEmphasis, width: 1.5),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.zero,
          ),
          textStyle: GoogleFonts.inter(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: PMCCColors.cleanWhite,
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: PMCCColors.softLavender,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.zero,
          ),
          textStyle: GoogleFonts.inter(
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      inputDecorationTheme: const InputDecorationTheme(
        filled: true,
        fillColor: PMCCColors.darkSurface,
        labelStyle: TextStyle(color: PMCCColors.softLavender),
        hintStyle: TextStyle(color: PMCCColors.textDarkMuted),
        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.zero,
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.zero,
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.zero,
          borderSide: BorderSide(color: PMCCColors.borderDarkEmphasis, width: 2.0),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.zero,
          borderSide: BorderSide(color: PMCCColors.red, width: 1.5),
        ),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: PMCCColors.warmGold,
        foregroundColor: PMCCColors.deepAubergine,
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      ),
    );
  }
}
