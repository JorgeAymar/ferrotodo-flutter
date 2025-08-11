
import 'package:flutter/material.dart';

/// A StatelessWidget that represents the product search screen.
///
/// This screen is a placeholder for future search functionality.
class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Buscar Productos'),
      ),
      /// Body of the screen, currently a placeholder text.
      body: Center(
        child: Text('Aquí irá la funcionalidad de búsqueda'),
      ),
    );
  }
}
