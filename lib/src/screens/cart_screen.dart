import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ferrotodo_flutter/src/providers/cart_provider.dart';

/// A StatelessWidget that represents the shopping cart screen.
///
/// Displays a list of items currently in the cart, their quantities, and the total amount.
/// Allows users to remove items and proceed to checkout.
class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    /// Access the CartProvider to get the current state of the shopping cart.
    final cart = Provider.of<CartProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('Carrito de Compras'),
      ),
      body: Column(
        children: [
          /// Expanded widget to allow the ListView to take available vertical space.
          Expanded(
            /// Displays the list of items in the cart.
            child: ListView.builder(
              itemCount: cart.items.length,
              itemBuilder: (context, index) {
                final cartItem = cart.items.values.toList()[index];
                return Card(
                  margin: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        /// Product image.
                        Image.network(cartItem.product.imageUrl, width: 50, height: 50, fit: BoxFit.cover),
                        SizedBox(width: 10),
                        /// Product details (name, quantity, price).
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(cartItem.product.name, style: TextStyle(fontWeight: FontWeight.bold)),
                              Text('Cantidad: ${cartItem.quantity}'),
                              Text('Precio: ${cartItem.product.price}'),
                            ],
                          ),
                        ),
                        /// Button to remove item from cart.
                        IconButton(
                          icon: Icon(Icons.delete),
                          onPressed: () {
                            cart.removeItem(cartItem.product.name);
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          /// Divider to separate cart items from total and checkout button.
          Divider(),
          /// Section displaying total amount and checkout button.
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                /// Displays the total amount of the cart.
                Consumer<CartProvider>(
                  builder: (context, cart, child) {
                    return Expanded(
                      child: Text(
                        'Total: \${cart.totalAmount.toStringAsFixed(2)}',
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                    );
                  },
                ),
                /// Button to proceed to payment.
                ElevatedButton(
                  onPressed: () {
                    // Lógica para proceder al pago
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Procediendo al pago...'))
                    );
                    cart.clearCart();
                  },
                  child: Text('Pagar'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}