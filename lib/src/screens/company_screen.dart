
import 'package:flutter/material.dart';

class CompanyScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Nuestra Empresa'),
      ),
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
