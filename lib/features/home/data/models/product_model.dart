import '../../domain/entities/product.dart';

class ProductModel extends Product {
  ProductModel({
    required super.id,
    required super.name,
    required super.description,
    required super.price,
    required super.stock,
    required super.images,
    required super.categoryId,
    required super.averageRating,
    required super.reviewCount,
    required super.brand,
    required super.brandUrl,
    required super.isFlashSale
  });

  factory ProductModel.fromJson(Map<String, dynamic> json, String id) {
    return ProductModel(
      id: id,
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      stock: json['stock'] ?? 0,
      images: List<String>.from(json['images'] ?? []),
      categoryId: json['categoryId'] ?? '',
      averageRating: (json['averageRating'] ?? 0).toDouble(),
      reviewCount: json['reviewCount'] ?? 0,
      brand: json['brand'] ?? '',
      brandUrl: json['brandUrl'] ?? '',
      isFlashSale: json['isFlashSale'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'description': description,
      'price': price,
      'stock': stock,
      'images': images,
      'categoryId': categoryId,
      'averageRating': averageRating,
      'reviewCount': reviewCount,
      'brand': brand,
      'brandUrl': brandUrl,
      'isFlashSale': isFlashSale, 
    };
  }
}
