
import 'package:ferrotodo_flutter/src/models/product.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ferrotodo_flutter/src/providers/cart_provider.dart';

class ProductDetailScreen extends StatelessWidget {
  final Product product;

  ProductDetailScreen({required this.product});

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        title: Text(product.name),
      ),
      body: Column(
        children: [
          Image.network(product.imageUrl),
          SizedBox(height: 16),
          Text(product.name, style: Theme.of(context).textTheme.headlineSmall),
          SizedBox(height: 8),
          Text(product.price, style: Theme.of(context).textTheme.titleMedium),
          SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {
              cart.addItem(product);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('${product.name} añadido al carrito')),
              );
            },
            child: Text('Añadir al Carrito'),
          ),
        ],
      ),
    );
  }
}
