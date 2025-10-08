class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final int stock;
  final List<String> images;
  final String categoryId;
  final double averageRating;
  final int reviewCount;
  final String brand;
  final String brandUrl;
  final bool isFlashSale;


  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.stock,
    required this.images,
    required this.categoryId,
    required this.averageRating,
    required this.reviewCount,
    required this.brand,
    required this.brandUrl,
    required this.isFlashSale
  });
}
