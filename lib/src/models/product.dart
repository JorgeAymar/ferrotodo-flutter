
class Product {
  final String name;
  final String price;
  final String imageUrl;
  final String? oldPrice;
  final bool isOffer;

  Product({
    required this.name,
    required this.price,
    required this.imageUrl,
    this.oldPrice,
    this.isOffer = false,
  });
}
