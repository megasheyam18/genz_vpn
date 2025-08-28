import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// A class that contains all theme configurations for the VPN application.
/// Implements Contemporary Dark Minimalism with Secure Midnight color scheme.
class AppTheme {
  AppTheme._();

  // Secure Midnight Color Palette
  static const Color primaryBackgroundDark = Color(0xFF1A1A1A);
  static const Color secondaryBackgroundDark = Color(0xFF2D2D2D);
  static const Color accentPrimary = Color(0xFFF5C842);
  static const Color accentSecondary = Color(0xFFFFE066);
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFB0B0B0);
  static const Color successState = Color(0xFF4CAF50);
  static const Color warningState = Color(0xFFFF9800);
  static const Color errorState = Color(0xFFF44336);
  static const Color surfaceAccent = Color(0xFF333333);

  // Light theme colors (minimal usage for system compatibility)
  static const Color primaryBackgroundLight = Color(0xFFF5F5F5);
  static const Color secondaryBackgroundLight = Color(0xFFFFFFFF);
  static const Color textPrimaryLight = Color(0xFF1A1A1A);
  static const Color textSecondaryLight = Color(0xFF666666);

  // Shadow and border colors
  static const Color shadowDark = Color(0x33000000); // 20% opacity black
  static const Color borderDark = Color(0x26FFFFFF); // 15% opacity white
  static const Color shadowLight = Color(0x1A000000);
  static const Color borderLight = Color(0x1A000000);

  /// Dark theme (primary theme for Gen Z users)
  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    colorScheme: ColorScheme(
      brightness: Brightness.dark,
      primary: accentPrimary,
      onPrimary: primaryBackgroundDark,
      primaryContainer: accentSecondary,
      onPrimaryContainer: primaryBackgroundDark,
      secondary: successState,
      onSecondary: textPrimary,
      secondaryContainer: surfaceAccent,
      onSecondaryContainer: textPrimary,
      tertiary: warningState,
      onTertiary: textPrimary,
      tertiaryContainer: errorState,
      onTertiaryContainer: textPrimary,
      error: errorState,
      onError: textPrimary,
      surface: secondaryBackgroundDark,
      onSurface: textPrimary,
      onSurfaceVariant: textSecondary,
      outline: borderDark,
      outlineVariant: Color(0x0DFFFFFF), // 5% opacity for subtle borders
      shadow: shadowDark,
      scrim: Color(0x80000000),
      inverseSurface: primaryBackgroundLight,
      onInverseSurface: textPrimaryLight,
      inversePrimary: Color(0xFFD4A017), // Darker gold for light backgrounds
    ),
    scaffoldBackgroundColor: primaryBackgroundDark,
    cardColor: secondaryBackgroundDark,
    dividerColor: borderDark,

    // AppBar theme for clean header design
    appBarTheme: AppBarTheme(
      backgroundColor: primaryBackgroundDark,
      foregroundColor: textPrimary,
      elevation: 0,
      shadowColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      titleTextStyle: GoogleFonts.inter(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: textPrimary,
        letterSpacing: 0.15,
      ),
      iconTheme: const IconThemeData(color: textPrimary, size: 24),
    ),

    // Card theme with minimal elevation
    cardTheme: CardTheme(
      color: secondaryBackgroundDark,
      elevation: 2,
      shadowColor: shadowDark,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    ),

    // Bottom navigation for main app navigation
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: secondaryBackgroundDark,
      selectedItemColor: accentPrimary,
      unselectedItemColor: textSecondary,
      type: BottomNavigationBarType.fixed,
      elevation: 4,
      selectedLabelStyle: GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w500,
      ),
      unselectedLabelStyle: GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w400,
      ),
    ),

    // Floating action button for connection states
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: accentPrimary,
      foregroundColor: primaryBackgroundDark,
      elevation: 4,
      focusElevation: 6,
      hoverElevation: 6,
      highlightElevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),

    // Button themes with golden accents
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        foregroundColor: primaryBackgroundDark,
        backgroundColor: accentPrimary,
        elevation: 2,
        shadowColor: shadowDark,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        textStyle: GoogleFonts.inter(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.15,
        ),
      ),
    ),

    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: accentPrimary,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        side: const BorderSide(color: accentPrimary, width: 1.5),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        textStyle: GoogleFonts.inter(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.15,
        ),
      ),
    ),

    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: accentPrimary,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        textStyle: GoogleFonts.inter(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.1,
        ),
      ),
    ),

    // Typography using Inter font family
    textTheme: _buildDarkTextTheme(),

    // Input decoration for forms and search
    inputDecorationTheme: InputDecorationTheme(
      fillColor: surfaceAccent,
      filled: true,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: borderDark),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: borderDark),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: accentPrimary, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: errorState),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: errorState, width: 2),
      ),
      labelStyle: GoogleFonts.inter(
        color: textSecondary,
        fontSize: 16,
        fontWeight: FontWeight.w400,
      ),
      hintStyle: GoogleFonts.inter(
        color: textSecondary,
        fontSize: 16,
        fontWeight: FontWeight.w400,
      ),
      prefixIconColor: textSecondary,
      suffixIconColor: textSecondary,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    ),

    // Switch theme for settings
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return accentPrimary;
        }
        return textSecondary;
      }),
      trackColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return accentPrimary.withValues(alpha: 0.3);
        }
        return surfaceAccent;
      }),
    ),

    // Checkbox theme
    checkboxTheme: CheckboxThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return accentPrimary;
        }
        return Colors.transparent;
      }),
      checkColor: WidgetStateProperty.all(primaryBackgroundDark),
      side: const BorderSide(color: borderDark, width: 1.5),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
    ),

    // Radio theme
    radioTheme: RadioThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return accentPrimary;
        }
        return textSecondary;
      }),
    ),

    // Progress indicators for connection states
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: accentPrimary,
      linearTrackColor: surfaceAccent,
      circularTrackColor: surfaceAccent,
    ),

    // Slider theme for settings
    sliderTheme: SliderThemeData(
      activeTrackColor: accentPrimary,
      thumbColor: accentPrimary,
      overlayColor: accentPrimary.withValues(alpha: 0.2),
      inactiveTrackColor: surfaceAccent,
      valueIndicatorColor: accentPrimary,
      valueIndicatorTextStyle: GoogleFonts.inter(
        color: primaryBackgroundDark,
        fontSize: 12,
        fontWeight: FontWeight.w500,
      ),
    ),

    // Tab bar theme for server selection
    tabBarTheme: TabBarTheme(
      labelColor: accentPrimary,
      unselectedLabelColor: textSecondary,
      indicatorColor: accentPrimary,
      indicatorSize: TabBarIndicatorSize.label,
      labelStyle: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.1,
      ),
      unselectedLabelStyle: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.1,
      ),
    ),

    // Tooltip theme
    tooltipTheme: TooltipThemeData(
      decoration: BoxDecoration(
        color: surfaceAccent,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: shadowDark,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      textStyle: GoogleFonts.inter(
        color: textPrimary,
        fontSize: 12,
        fontWeight: FontWeight.w400,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    ),

    // Snackbar theme for notifications
    snackBarTheme: SnackBarThemeData(
      backgroundColor: surfaceAccent,
      contentTextStyle: GoogleFonts.inter(
        color: textPrimary,
        fontSize: 14,
        fontWeight: FontWeight.w400,
      ),
      actionTextColor: accentPrimary,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 4,
    ),

    // List tile theme
    listTileTheme: ListTileThemeData(
      tileColor: Colors.transparent,
      selectedTileColor: surfaceAccent,
      iconColor: textSecondary,
      selectedColor: accentPrimary,
      textColor: textPrimary,
      titleTextStyle: GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: textPrimary,
      ),
      subtitleTextStyle: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: textSecondary,
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    ),

    // Drawer theme
    drawerTheme: DrawerThemeData(
      backgroundColor: primaryBackgroundDark,
      surfaceTintColor: Colors.transparent,
      elevation: 4,
      shadowColor: shadowDark,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(16),
          bottomRight: Radius.circular(16),
        ),
      ),
    ), dialogTheme: DialogThemeData(backgroundColor: secondaryBackgroundDark),
  );

  /// Light theme (minimal implementation for system compatibility)
  static ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    colorScheme: ColorScheme(
      brightness: Brightness.light,
      primary: Color(0xFFD4A017), // Darker gold for light theme
      onPrimary: primaryBackgroundLight,
      primaryContainer: accentSecondary,
      onPrimaryContainer: textPrimaryLight,
      secondary: successState,
      onSecondary: textPrimary,
      secondaryContainer: Color(0xFFF0F0F0),
      onSecondaryContainer: textPrimaryLight,
      tertiary: warningState,
      onTertiary: textPrimary,
      tertiaryContainer: errorState,
      onTertiaryContainer: textPrimary,
      error: errorState,
      onError: textPrimary,
      surface: secondaryBackgroundLight,
      onSurface: textPrimaryLight,
      onSurfaceVariant: textSecondaryLight,
      outline: borderLight,
      outlineVariant: Color(0x0D000000),
      shadow: shadowLight,
      scrim: Color(0x80000000),
      inverseSurface: primaryBackgroundDark,
      onInverseSurface: textPrimary,
      inversePrimary: accentPrimary,
    ),
    scaffoldBackgroundColor: primaryBackgroundLight,
    cardColor: secondaryBackgroundLight,
    dividerColor: borderLight,
    textTheme: _buildLightTextTheme(), dialogTheme: DialogThemeData(backgroundColor: secondaryBackgroundLight),
    // Note: Light theme uses minimal configuration as dark theme is primary
  );

  /// Build dark theme text styles using Inter font
  static TextTheme _buildDarkTextTheme() {
    return TextTheme(
      // Display styles for large headings
      displayLarge: GoogleFonts.inter(
        fontSize: 57,
        fontWeight: FontWeight.w700,
        color: textPrimary,
        letterSpacing: -0.25,
        height: 1.12,
      ),
      displayMedium: GoogleFonts.inter(
        fontSize: 45,
        fontWeight: FontWeight.w700,
        color: textPrimary,
        letterSpacing: 0,
        height: 1.16,
      ),
      displaySmall: GoogleFonts.inter(
        fontSize: 36,
        fontWeight: FontWeight.w600,
        color: textPrimary,
        letterSpacing: 0,
        height: 1.22,
      ),

      // Headline styles for section headers
      headlineLarge: GoogleFonts.inter(
        fontSize: 32,
        fontWeight: FontWeight.w600,
        color: textPrimary,
        letterSpacing: 0,
        height: 1.25,
      ),
      headlineMedium: GoogleFonts.inter(
        fontSize: 28,
        fontWeight: FontWeight.w600,
        color: textPrimary,
        letterSpacing: 0,
        height: 1.29,
      ),
      headlineSmall: GoogleFonts.inter(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: textPrimary,
        letterSpacing: 0,
        height: 1.33,
      ),

      // Title styles for cards and dialogs
      titleLarge: GoogleFonts.inter(
        fontSize: 22,
        fontWeight: FontWeight.w600,
        color: textPrimary,
        letterSpacing: 0,
        height: 1.27,
      ),
      titleMedium: GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: textPrimary,
        letterSpacing: 0.15,
        height: 1.50,
      ),
      titleSmall: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: textPrimary,
        letterSpacing: 0.1,
        height: 1.43,
      ),

      // Body styles for main content
      bodyLarge: GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: textPrimary,
        letterSpacing: 0.5,
        height: 1.50,
      ),
      bodyMedium: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: textPrimary,
        letterSpacing: 0.25,
        height: 1.43,
      ),
      bodySmall: GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: textSecondary,
        letterSpacing: 0.4,
        height: 1.33,
      ),

      // Label styles for buttons and captions
      labelLarge: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: textPrimary,
        letterSpacing: 0.1,
        height: 1.43,
      ),
      labelMedium: GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: textSecondary,
        letterSpacing: 0.5,
        height: 1.33,
      ),
      labelSmall: GoogleFonts.inter(
        fontSize: 11,
        fontWeight: FontWeight.w500,
        color: textSecondary,
        letterSpacing: 0.5,
        height: 1.45,
      ),
    );
  }

  /// Build light theme text styles (minimal for compatibility)
  static TextTheme _buildLightTextTheme() {
    return TextTheme(
      bodyLarge: GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: textPrimaryLight,
        letterSpacing: 0.5,
        height: 1.50,
      ),
      bodyMedium: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: textPrimaryLight,
        letterSpacing: 0.25,
        height: 1.43,
      ),
      titleMedium: GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: textPrimaryLight,
        letterSpacing: 0.15,
        height: 1.50,
      ),
    );
  }

  /// Get monospace text style for technical data (IP addresses, connection times)
  static TextStyle getMonospaceStyle({
    required bool isDark,
    double fontSize = 14,
    FontWeight fontWeight = FontWeight.w400,
  }) {
    return GoogleFonts.jetBrainsMono(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: isDark ? textPrimary : textPrimaryLight,
      letterSpacing: 0,
      height: 1.4,
    );
  }

  /// Get accent gradient for connection button states
  static LinearGradient getConnectionGradient({required bool isConnected}) {
    if (isConnected) {
      return const LinearGradient(
        colors: [successState, Color(0xFF66BB6A)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );
    } else {
      return const LinearGradient(
        colors: [accentPrimary, accentSecondary],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );
    }
  }

  /// Get box shadow for cards with minimal elevation
  static List<BoxShadow> getCardShadow({required bool isDark}) {
    return [
      BoxShadow(
        color: isDark ? shadowDark : shadowLight,
        blurRadius: 8,
        offset: const Offset(0, 2),
        spreadRadius: 0,
      ),
    ];
  }
}
