
import 'package:flutter/material.dart';

/// A StatelessWidget that displays information about the company.
///
/// This screen provides a brief overview of Ferrotodo's mission and values.
class CompanyScreen extends StatelessWidget {
  const CompanyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Nuestra Empresa'),
      ),
      /// Centered content area displaying the company's description.
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Text(
            'Ferrotodo es una empresa líder en la distribución de productos de ferretería y materiales de construcción. Con años de experiencia en el mercado, nos dedicamos a ofrecer productos de alta calidad y un servicio excepcional a nuestros clientes. Nuestra misión es ser el socio confiable para todos sus proyectos, grandes o pequeños.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16),
          ),
        ),
      ),
    );
  }
}
