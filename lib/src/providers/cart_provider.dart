import 'package:flutter/material.dart';
import 'package:ferrotodo_flutter/src/models/product.dart';

/// Represents a single item in the shopping cart.
class CartItem {
  /// The product associated with this cart item.
  final Product product;

  /// The quantity of this product in the cart.
  int quantity;

  /// Creates a [CartItem] with the given [product] and [quantity].
  CartItem({required this.product, this.quantity = 1});
}

/// A ChangeNotifier that manages the state of the shopping cart.
///
/// Provides methods to add, remove, and clear items from the cart,
/// and calculates the total number of items and the total amount.
class CartProvider with ChangeNotifier {
  /// Internal map to store cart items, keyed by product name.
  Map<String, CartItem> _items = {};

  /// Returns a copy of the current cart items.
  Map<String, CartItem> get items => {..._items};

  /// Returns the total number of items in the cart.
  int get itemCount {
    return _items.values.fold(0, (sum, item) => sum + item.quantity);
  }

  /// Adds a [product] to the cart.
  /// If the product already exists, its quantity is incremented.
  /// Otherwise, a new [CartItem] is created with a quantity of 1.
  void addItem(Product product) {
    if (_items.containsKey(product.name)) {
      _items.update(product.name, (existingItem) => CartItem(product: existingItem.product, quantity: existingItem.quantity + 1));
    } else {
      _items.putIfAbsent(product.name, () => CartItem(product: product));
    }
    notifyListeners();
  }

  /// Removes a product from the cart based on its [productName].
  void removeItem(String productName) {
    _items.remove(productName);
    notifyListeners();
  }

  /// Clears all items from the cart.
  void clearCart() {
    _items = {};
    notifyListeners();
  }

  /// Calculates and returns the total amount of all items in the cart.
  double get totalAmount {
    var total = 0.0;
    _items.forEach((key, cartItem) {
      // Parses the product price (removing '$') and multiplies by quantity.
      total += double.parse(cartItem.product.price.replaceAll('\$', '').replaceAll(',', '')) * cartItem.quantity;
    });
    return total;
  }
}