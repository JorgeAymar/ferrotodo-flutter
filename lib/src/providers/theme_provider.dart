
import 'package:flutter/material.dart';

/// A ChangeNotifier that manages the application's theme mode.
///
/// Allows toggling between light and dark themes.
class ThemeProvider with ChangeNotifier {
  /// The current theme mode of the application.
  ThemeMode _themeMode = ThemeMode.light;

  /// Getter for the current theme mode.
  ThemeMode get themeMode => _themeMode;

  /// Toggles the application's theme between light and dark mode.
  ///
  /// If [isDarkMode] is true, sets the theme to [ThemeMode.dark];
  /// otherwise, sets it to [ThemeMode.light].
  void toggleTheme(bool isDarkMode) {
    _themeMode = isDarkMode ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }
}
