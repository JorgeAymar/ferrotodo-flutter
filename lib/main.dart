
import 'package:ferrotodo_flutter/src/providers/cart_provider.dart';
import 'package:ferrotodo_flutter/src/providers/theme_provider.dart';
import 'package:ferrotodo_flutter/src/widgets/main_scaffold.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

/// Entry point of the Ferrotodo Flutter application.
///
/// Sets up the application with `MultiProvider` to manage global states
/// such as theming (`ThemeProvider`) and shopping cart (`CartProvider`).
void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => ThemeProvider()),
        ChangeNotifierProvider(create: (context) => CartProvider()),
      ],
      child: MyApp(),
    ),
  );
}

/// The root widget of the Ferrotodo application.
///
/// It configures the `MaterialApp` with light and dark themes,
/// and uses `ThemeProvider` to dynamically switch between them.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Consumer listens to changes in ThemeProvider to rebuild the MaterialApp
    // when the theme mode changes.
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return MaterialApp(
          title: 'Ferrotodo',
          // Define the light theme for the application.
          theme: ThemeData(
            primarySwatch: Colors.amber,
            visualDensity: VisualDensity.adaptivePlatformDensity,
            brightness: Brightness.light,
          ),
          // Define the dark theme for the application.
          darkTheme: ThemeData(
            primarySwatch: Colors.amber,
            visualDensity: VisualDensity.adaptivePlatformDensity,
            brightness: Brightness.dark,
          ),
          // Set the current theme mode based on ThemeProvider's state.
          themeMode: themeProvider.themeMode,
          // The main scaffold of the application, containing the navigation.
          home: MainScaffold(),
        );
      },
    );
  }
}
