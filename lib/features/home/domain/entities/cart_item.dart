import 'package:equatable/equatable.dart';

class CartItem extends Equatable {
  final String id;
  final String productId;
  final String name;
  final String imageUrl;
  final double price;
  final int qty;
  final Map<String, dynamic>? variant;
  final DateTime addedAt;

   CartItem({
    required this.id,
    required this.productId,
    required this.name,
    required this.imageUrl,
    required this.price,
    required this.qty,
    this.variant,
    required this.addedAt,
  });

  CartItem copyWith({
    String? id,
    String? productId,
    String? name,
    String? imageUrl,
    double? price,
    int? qty,
    Map<String, dynamic>? variant,
    DateTime? addedAt,
  }) {
    return CartItem(
      id: id ?? this.id,
      productId: productId ?? this.productId,
      name: name ?? this.name,
      imageUrl: imageUrl ?? this.imageUrl,
      price: price ?? this.price,
      qty: qty ?? this.qty,
      variant: variant ?? this.variant,
      addedAt: addedAt ?? this.addedAt,
    );
  }

  factory CartItem.empty() => CartItem(
    id: '',
    productId: '',
    name: '',
    imageUrl: '',
    price: 0.0,
    qty: 0,
    variant: null,
    addedAt: DateTime.now(),
  );

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'productId': productId,
      'name': name,
      'imageUrl': imageUrl,
      'price': price,
      'qty': qty,
      'variant': variant,
      'addedAt': addedAt.toIso8601String(),
    };
  }

  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(
      id: json['id'] as String,
      productId: json['productId'] as String,
      name: json['name'] as String,
      imageUrl: json['imageUrl'] as String,
      price: (json['price'] as num).toDouble(),
      qty: json['qty'] as int,
      variant: json['variant'] as Map<String, dynamic>?,
      addedAt: DateTime.parse(json['addedAt'] as String),
    );
  }

  @override
  List<Object?> get props => [
    id,
    productId,
    name,
    imageUrl,
    price,
    qty,
    variant,
    addedAt,
  ];

  @override
  String toString() {
    return 'CartItem(id: $id, productId: $productId, name: $name, qty: $qty, price: $price)';
  }
}