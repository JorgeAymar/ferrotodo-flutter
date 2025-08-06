
import 'package:ferrotodo_flutter/src/models/product.dart';

/// Represents a product category in the Ferrotodo application.
class Category {
  /// The name of the category.
  final String name;

  /// A list of products belonging to this category.
  final List<Product> products;

  /// Creates a [Category] instance.
  Category({required this.name, required this.products});
}
