
/// Represents a product in the Ferrotodo application.
class Product {
  /// The name of the product.
  final String name;

  /// The current price of the product.
  final String price;

  /// The URL of the product's image.
  final String imageUrl;

  /// The old price of the product, if it's on offer. Can be null.
  final String? oldPrice;

  /// Indicates whether the product is currently on offer.
  final bool isOffer;

  /// Creates a [Product] instance.
  Product({
    required this.name,
    required this.price,
    required this.imageUrl,
    this.oldPrice,
    this.isOffer = false,
  });
}
