import 'package:ferrotodo_flutter/src/models/category.dart';
import 'package:ferrotodo_flutter/src/screens/product_detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ferrotodo_flutter/src/providers/cart_provider.dart';

/// A StatelessWidget that displays a list of products for a given category.
///
/// Products are displayed in a grid layout, and users can view product details
/// or add products to the shopping cart.
class ProductListScreen extends StatelessWidget {
  /// The category whose products are to be displayed.
  final Category category;

  /// Creates a [ProductListScreen] with the given [category].
  ProductListScreen({required this.category});

  @override
  Widget build(BuildContext context) {
    /// Access the [CartProvider] to manage the shopping cart.
    final cart = Provider.of<CartProvider>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        title: Text(category.name),
      ),
      /// Grid view to display products within the selected category.
      /// Each product is represented by a [Card].
      body: GridView.builder(
        padding: const EdgeInsets.all(10.0),
        itemCount: category.products.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 10.0,
          mainAxisSpacing: 10.0,
          childAspectRatio: 0.7,
        ),
        itemBuilder: (context, index) {
          final product = category.products[index];
          return Card(
            elevation: 5,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// Product image, wrapped in a [GestureDetector] to navigate to product details.
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ProductDetailScreen(product: product),
                        ),
                      );
                    },
                    child: Center(
                      child: Image.network(
                        product.imageUrl,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                /// Product name.
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    product.name,
                    style: Theme.of(context).textTheme.titleMedium,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                /// Product price and old price (if applicable).
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
                  child: Row(
                    children: [
                      Text(
                        product.price,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: (product.isOffer ?? false) ? Colors.red : Colors.black,
                        ),
                      ),
                      /// Displays old price with a strikethrough if the product is on offer.
                      if (product.isOffer ?? false)
                        SizedBox(width: 8),
                      if (product.isOffer ?? false)
                        Text(
                          product.oldPrice ?? '',
                          style: TextStyle(
                            decoration: TextDecoration.lineThrough,
                            color: Colors.grey,
                          ),
                        ),
                    ],
                  ),
                ),
                /// Button to add the product to the cart.
                Align(
                  alignment: Alignment.bottomRight,
                  child: IconButton(
                    icon: Icon(Icons.add_shopping_cart),
                    onPressed: () {
                      cart.addItem(product);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('${product.name} añadido al carrito')),
                      );
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}