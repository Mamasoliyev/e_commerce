import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:e_commerce/features/home/domain/entities/cart_item.dart';

class CartItemModel extends CartItem {
  CartItemModel({
    required super.id,
    required super.productId,
    required super.name,
    required super.imageUrl,
    required super.price,
    required super.qty,
    super.variant,
    required super.addedAt,
  });

  factory CartItemModel.fromJson(Map<String, dynamic> json, String id) {
    return CartItemModel(
      id: id,
      productId: json['productId'],
      name: json['name'],
      imageUrl: json['imageUrl'],
      price: (json['price'] as num).toDouble(),
      qty: json['qty'],
      variant: json['variant'],
      addedAt: (json['addedAt'] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'productId': productId,
      'name': name,
      'imageUrl': imageUrl,
      'price': price,
      'qty': qty,
      'variant': variant,
      'addedAt': addedAt,
    };
  }
   factory CartItemModel.empty() {
    return CartItemModel(
      id: '',
      productId: '',
      name: '',
      imageUrl: '',
      price: 0.0,
      qty: 0,
      variant: null,
      addedAt: DateTime.now(),
    );
  }
}
