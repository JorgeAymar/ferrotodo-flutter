import 'package:ferrotodo_flutter/src/services/api_service.dart';
import 'package:ferrotodo_flutter/src/models/product.dart';
import 'package:ferrotodo_flutter/src/screens/product_detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ferrotodo_flutter/src/providers/cart_provider.dart';

/// A StatelessWidget that represents the home screen of the application.
///
/// Displays sections for "Most Sold Products" and "Products on Offer".
class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  /// List of most sold products, fetched from ApiService.
  final List<Product> mostSoldProducts = ApiService.getMostSoldProducts();

  @override
  Widget build(BuildContext context) {
    /// List of products on offer, fetched from ApiService.
    final List<Product> offerProducts = ApiService.getOfferProducts();

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Section for "Most Sold Products".
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Text(
              'Productos Más Vendidos',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
          ),
          /// Horizontal list of most sold products.
          /// Grid view of most sold products, showing a maximum of 20 items
          /// with 2 products per row.
          GridView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.all(10.0),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10.0,
              mainAxisSpacing: 10.0,
              childAspectRatio: 0.7, // Adjust as needed to fit content
            ),
            itemCount: mostSoldProducts.length > 6 ? 6 : mostSoldProducts.length,
            itemBuilder: (context, index) {
              final product = mostSoldProducts[index];
              return Card(
                elevation: 5,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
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
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        product.name,
                        style: Theme.of(context).textTheme.titleSmall,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
                      child: Text(
                        product.price,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ),
                    /// "Comprar" (Buy) button to add the product to the cart.
                    Align(
                      alignment: Alignment.bottomRight,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: ElevatedButton(
                          onPressed: () {
                            /// Adds the product to the cart using CartProvider.
                            final cart = Provider.of<CartProvider>(context, listen: false);
                            cart.addItem(product);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('${product.name} añadido al carrito!'))
                            );
                          },
                          child: Text('Comprar'),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
          /// Section for "Products on Offer".
          Container(
            color: Colors.yellow, // Fondo amarillo
            padding: const EdgeInsets.all(10.0),
            child: Text(
              'Productos en Oferta',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
          ),
          /// Grid view of products on offer, showing a maximum of 20 items
          /// with 2 products per row.
          GridView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.all(10.0),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10.0,
              mainAxisSpacing: 10.0,
              childAspectRatio: 0.7, // Adjust as needed to fit content
            ),
            itemCount: offerProducts.length > 6 ? 6 : offerProducts.length,
            itemBuilder: (context, index) {
              final product = offerProducts[index];
              return Card(
                elevation: 5,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Center(
                        child: Image.network(
                          product.imageUrl,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        product.name,
                        style: Theme.of(context).textTheme.titleSmall,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
                      child: Text(
                        product.price,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ),
                    /// Displays old price with a strikethrough if available.
                    if (product.oldPrice != null)
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: Text(
                          product.oldPrice!,
                          style: TextStyle(
                            decoration: TextDecoration.lineThrough,
                            color: Colors.grey,
                          ),
                        ),
                      ),
                    /// "Comprar" (Buy) button to add the product to the cart.
                    Align(
                      alignment: Alignment.bottomRight,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: ElevatedButton(
                          onPressed: () {
                            /// Adds the product to the cart using CartProvider.
                            final cart = Provider.of<CartProvider>(context, listen: false);
                            cart.addItem(product);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('${product.name} añadido al carrito!'))
                            );
                          },
                          child: Text('Comprar'),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}