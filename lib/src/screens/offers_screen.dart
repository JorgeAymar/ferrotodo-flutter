
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ferrotodo_flutter/src/providers/cart_provider.dart';
import 'package:ferrotodo_flutter/src/models/product.dart';
import 'package:ferrotodo_flutter/src/services/api_service.dart';
import 'package:ferrotodo_flutter/src/screens/product_detail_screen.dart';

/// A StatelessWidget that displays a grid of special offer products.
///
/// Products on offer are fetched from [ApiService] and displayed in a grid layout.
class OffersScreen extends StatelessWidget {
  OffersScreen({super.key});

  /// List of products currently on offer, fetched from [ApiService].
  final List<Product> offerProducts = ApiService.getOfferProducts();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Ofertas Especiales'),
      ),
      /// Grid view to display products on offer.
      /// Each product is represented by a [Card] that can be tapped.
      body: GridView.builder(
        padding: const EdgeInsets.all(10.0),
        itemCount: offerProducts.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 10.0,
          mainAxisSpacing: 10.0,
          childAspectRatio: 0.7,
        ),
        itemBuilder: (context, index) {
          final product = offerProducts[index];
          return GestureDetector(
            /// Navigates to [ProductDetailScreen] when a product card is tapped,
            /// passing the selected product.
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ProductDetailScreen(product: product),
                ),
              );
            },
            child: Card(
              elevation: 5,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// Product image.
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
                            color: Colors.red,
                          ),
                        ),
                        SizedBox(width: 8),
                        Text(
                          product.oldPrice!,
                          style: TextStyle(
                            decoration: TextDecoration.lineThrough,
                            color: Colors.grey,
                          ),
                        ),
                      ],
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
            ),
          );
        },
      ),
    );
  }
}
