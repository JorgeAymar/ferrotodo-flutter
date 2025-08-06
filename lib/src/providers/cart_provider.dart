
import 'package:flutter/material.dart';
import 'package:ferrotodo_flutter/src/models/product.dart';

class CartItem {
  final Product product;
  int quantity;

  CartItem({required this.product, this.quantity = 1});
}

class CartProvider with ChangeNotifier {
  Map<String, CartItem> _items = {};

  Map<String, CartItem> get items => {..._items};

  int get itemCount {
    return _items.values.fold(0, (sum, item) => sum + item.quantity);
  }

  void addItem(Product product) {
    if (_items.containsKey(product.name)) {
      _items.update(product.name, (existingItem) => CartItem(product: existingItem.product, quantity: existingItem.quantity + 1));
    } else {
      _items.putIfAbsent(product.name, () => CartItem(product: product));
    }
    notifyListeners();
  }

  void removeItem(String productName) {
    _items.remove(productName);
    notifyListeners();
  }

  void clearCart() {
    _items = {};
    notifyListeners();
  }

  double get totalAmount {
    var total = 0.0;
    _items.forEach((key, cartItem) {
      total += double.parse(cartItem.product.price.replaceAll('\$', '')) * cartItem.quantity;
    });
    return total;
  }
}
