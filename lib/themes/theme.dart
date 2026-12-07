import 'package:material_ui/material_ui.dart';

/// Defines the shared visual theme for the app.
class AppTheme {
  final ThemeData appTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF6F4E37),
      brightness: Brightness.light,
    ),
    scaffoldBackgroundColor: const Color(0xFFFFFBF7),
  );
}
