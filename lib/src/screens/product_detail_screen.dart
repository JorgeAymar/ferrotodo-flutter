
import 'package:ferrotodo_flutter/src/models/product.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ferrotodo_flutter/src/providers/cart_provider.dart';

/// A StatelessWidget that displays the detailed information of a single product.
///
/// Allows users to view product details and add the product to the shopping cart.
class ProductDetailScreen extends StatelessWidget {
  /// The product to display details for.
  final Product product;

  /// Creates a [ProductDetailScreen] with the given [product].
  const ProductDetailScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    /// Access the [CartProvider] to manage the shopping cart.
    final cart = Provider.of<CartProvider>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        title: Text(product.name),
      ),
      body: Column(
        children: [
          /// Displays the product image.
          Image.network(product.imageUrl),
          SizedBox(height: 16),
          /// Displays the product name.
          Text(product.name, style: Theme.of(context).textTheme.headlineSmall),
          SizedBox(height: 8),
          /// Displays the product price.
          Text(product.price, style: Theme.of(context).textTheme.titleMedium),
          SizedBox(height: 16),
          /// Button to add the product to the cart.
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
