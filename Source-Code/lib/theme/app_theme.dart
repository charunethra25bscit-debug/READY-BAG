import 'package:material_ui/material_ui.dart';

class AppTheme {
  // Core brand palette: Navy Blue, White, Light Grey
  static const Color navyDark = Color(0xFF0B1F3A);
  static const Color navyPrimary = Color(0xFF132E54);
  static const Color navyLight = Color(0xFF1E4478);
  static const Color navyTint = Color(0xFFE8EEF6);

  static const Color white = Color(0xFFFFFFFF);
  static const Color lightGreyBg = Color(0xFFF3F5F8);
  static const Color lightGreyBorder = Color(0xFFE2E8F0);
  static const Color slateMuted = Color(0xFF64748B);

  // Semantic accents
  static const Color emergencyRed = Color(0xFFC62828);
  static const Color warningAmber = Color(0xFFD97706);
  static const Color safeGreen = Color(0xFF15803D);
  static const Color infoBlue = Color(0xFF1D4ED8);

  static ThemeData light() {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: navyPrimary,
      brightness: Brightness.light,
      primary: navyPrimary,
      onPrimary: white,
      primaryContainer: navyTint,
      onPrimaryContainer: navyDark,
      secondary: navyLight,
      onSecondary: white,
      secondaryContainer: const Color(0xFFEDF2F7),
      onSecondaryContainer: navyDark,
      tertiary: infoBlue,
      error: emergencyRed,
      surface: white,
      onSurface: navyDark,
      onSurfaceVariant: slateMuted,
      outline: const Color(0xFFCBD5E1),
      outlineVariant: lightGreyBorder,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: lightGreyBg,
      appBarTheme: const AppBarTheme(
        centerTitle: false,
        elevation: 0,
        scrolledUnderElevation: 0.5,
        backgroundColor: white,
        foregroundColor: navyDark,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: TextStyle(
          color: navyDark,
          fontSize: 20,
          fontWeight: FontWeight.w800,
          letterSpacing: -0.4,
        ),
        iconTheme: IconThemeData(color: navyPrimary),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: white,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: lightGreyBorder, width: 1),
        ),
        margin: EdgeInsets.zero,
      ),
      navigationBarTheme: NavigationBarThemeData(
        elevation: 0,
        height: 70,
        backgroundColor: white,
        surfaceTintColor: Colors.transparent,
        indicatorColor: navyTint,
        indicatorShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final isSelected = states.contains(WidgetState.selected);
          return IconThemeData(
            size: 23,
            color: isSelected ? navyPrimary : slateMuted,
          );
        }),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final isSelected = states.contains(WidgetState.selected);
          return TextStyle(
            fontSize: 11.5,
            fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
            color: isSelected ? navyPrimary : slateMuted,
          );
        }),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: white,
        selectedColor: navyPrimary,
        secondarySelectedColor: navyPrimary,
        side: const BorderSide(color: lightGreyBorder),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        labelStyle: const TextStyle(
          fontSize: 12.5,
          fontWeight: FontWeight.w600,
          color: navyDark,
        ),
        secondaryLabelStyle: const TextStyle(
          fontSize: 12.5,
          fontWeight: FontWeight.w700,
          color: white,
        ),
        checkmarkColor: white,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: navyPrimary,
          foregroundColor: white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 13),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: navyPrimary,
          side: const BorderSide(color: Color(0xFFCBD5E1)),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: navyPrimary,
        foregroundColor: white,
        elevation: 3,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      dividerTheme: const DividerThemeData(
        color: lightGreyBorder,
        thickness: 1,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: white,
        hintStyle: const TextStyle(color: slateMuted, fontSize: 14),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: lightGreyBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: lightGreyBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: navyPrimary, width: 1.8),
        ),
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: navyPrimary,
        linearTrackColor: lightGreyBorder,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: navyDark,
        contentTextStyle: const TextStyle(color: white),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  static ThemeData dark() {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: navyPrimary,
      brightness: Brightness.dark,
      primary: const Color(0xFF93C5FD),
      onPrimary: navyDark,
      primaryContainer: const Color(0xFF172D4F),
      onPrimaryContainer: const Color(0xFFDBEAFE),
      secondary: const Color(0xFF60A5FA),
      error: const Color(0xFFF87171),
      surface: const Color(0xFF0E1A2B),
      onSurface: const Color(0xFFF1F5F9),
      onSurfaceVariant: const Color(0xFF94A3B8),
      outline: const Color(0xFF334155),
      outlineVariant: const Color(0xFF24344B),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: const Color(0xFF081220),
      appBarTheme: const AppBarTheme(
        centerTitle: false,
        elevation: 0,
        scrolledUnderElevation: 0.5,
        backgroundColor: Color(0xFF0E1A2B),
        foregroundColor: Color(0xFFF1F5F9),
        surfaceTintColor: Colors.transparent,
        titleTextStyle: TextStyle(
          color: Color(0xFFF1F5F9),
          fontSize: 20,
          fontWeight: FontWeight.w800,
          letterSpacing: -0.4,
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: const Color(0xFF12233A),
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: Color(0xFF24344B)),
        ),
        margin: EdgeInsets.zero,
      ),
      navigationBarTheme: NavigationBarThemeData(
        elevation: 0,
        height: 70,
        backgroundColor: const Color(0xFF0E1A2B),
        surfaceTintColor: Colors.transparent,
        indicatorColor: const Color(0xFF1E3A5F),
        indicatorShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final isSelected = states.contains(WidgetState.selected);
          return TextStyle(
            fontSize: 11.5,
            fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
            color: isSelected
                ? colorScheme.primary
                : colorScheme.onSurfaceVariant,
          );
        }),
      ),
      chipTheme: ChipThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: const Color(0xFF12233A),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFF334155)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFF24344B)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: colorScheme.primary, width: 1.8),
        ),
      ),
    );
  }
}
