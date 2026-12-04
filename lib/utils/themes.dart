import 'package:material_ui/material_ui.dart';

class AppTheme {
  static final light = _createLightTheme();

  static ThemeData _createLightTheme() {
    final colorScheme =
        ColorScheme.fromSeed(
          seedColor: const Color(0xFF6D7D70),
          brightness: Brightness.light,
        ).copyWith(
          surface: const Color(0xFFF7F6F2),
          primary: const Color(0xFF687A6C),
          onPrimary: Colors.white,
          primaryContainer: const Color(0xFFE0E7DE),
          onPrimaryContainer: const Color(0xFF28352B),
          secondary: const Color(0xFF9A826D),
          tertiary: const Color(0xFF8F7470),
        );

    return ThemeData(
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colorScheme.surface,
      useMaterial3: true,
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.surface,
        surfaceTintColor: Colors.transparent,
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        margin: EdgeInsets.zero,
        color: colorScheme.surfaceContainerLow,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
          side: BorderSide(color: colorScheme.outlineVariant),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: colorScheme.surface,
        indicatorColor: colorScheme.primaryContainer,
        elevation: 0,
      ),
      navigationRailTheme: NavigationRailThemeData(
        backgroundColor: colorScheme.surface,
        indicatorColor: colorScheme.primaryContainer,
        elevation: 0,
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: colorScheme.inverseSurface,
        contentTextStyle: TextStyle(color: colorScheme.onInverseSurface),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    );
  }
}
