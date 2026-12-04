import 'package:material_ui/material_ui.dart';

class AppTheme {
  static final light = ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF315C9B),
      brightness: Brightness.light,
    ),
    useMaterial3: true,
    cardTheme: const CardThemeData(elevation: 1, margin: EdgeInsets.zero),
  );
}
