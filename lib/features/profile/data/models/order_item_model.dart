
import 'package:e_commerce/features/profile/domain/entities/order_item_entity.dart';

class OrderItemModel extends OrderItem {
  OrderItemModel({
    required super.productId,
    required super.name,
    required super.price,
    required super.qty,
    super.variant,
  });

  factory OrderItemModel.fromJson(Map<String, dynamic> json) {
    return OrderItemModel(
      productId: json['productId'] ?? '',
      name: json['name'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      qty: (json['qty'] ?? 0) as int,
      variant: json['variant'],
    );
  }

  Map<String, dynamic> toJson() => {
    'productId': productId,
    'name': name,
    'price': price,
    'qty': qty,
    'variant': variant,
  };
}
