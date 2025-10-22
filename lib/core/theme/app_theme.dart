import 'package:flutter/material.dart';

/// Defines the application's theme data.
class AppTheme {
  /// Returns the configured [ThemeData] for the app.
  ///
  /// It uses Material 3 and a color scheme generated from a seed color
  /// to ensure a modern and consistent look and feel.
  ThemeData getTheme() {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFF484A7E),
        brightness: Brightness.dark,
      ),
    );
  }
}
