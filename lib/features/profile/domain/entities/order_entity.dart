import 'package:e_commerce/features/profile/domain/entities/order_item_entity.dart';

class OrderEntity {
  final String id;
  final List<OrderItem> items;
  final double totalPrice;
  final String status;
  final Map<String, dynamic>? shippingAddress;
  final DateTime createdAt;
  final DateTime? updatedAt;

  OrderEntity({
    required this.id,
    required this.items,
    required this.totalPrice,
    required this.status,
    this.shippingAddress,
    required this.createdAt,
    this.updatedAt,
  });
}
