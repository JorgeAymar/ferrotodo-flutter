
import 'package:ferrotodo_flutter/src/providers/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

/// A StatelessWidget that represents the application's settings screen.
///
/// Allows users to toggle between light and dark themes.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    /// Access the [ThemeProvider] to manage and toggle the application's theme.
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('Ajustes'),
      ),
      /// Body of the screen, containing a list of settings options.
      body: ListView(
        children: [
          /// A switch tile to toggle dark mode.
          /// Updates the [ThemeProvider] when its value changes.
          SwitchListTile(
            title: Text('Modo Oscuro'),
            value: themeProvider.themeMode == ThemeMode.dark,
            onChanged: (bool value) {
              themeProvider.toggleTheme(value);
            },
            secondary: Icon(Icons.dark_mode),
          ),
        ],
      ),
    );
  }
}
