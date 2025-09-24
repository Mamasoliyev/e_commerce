import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:e_commerce/features/profile/domain/entities/order_entity.dart';
import 'order_item_model.dart';

class OrderModel extends OrderEntity {
  OrderModel({
    required super.id,
    required super.items,
    required super.totalPrice,
    required super.status,
    super.shippingAddress,
    required super.createdAt,
    super.updatedAt,
  });

  factory OrderModel.fromDoc(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>? ?? {};
    final itemsRaw = data['items'] as List<dynamic>? ?? [];
    final items = itemsRaw
        .map((e) => OrderItemModel.fromJson(Map<String, dynamic>.from(e)))
        .toList();

    final Timestamp? createdTs = data['createdAt'] as Timestamp?;
    final Timestamp? updatedTs = data['updatedAt'] as Timestamp?;

    return OrderModel(
      id: doc.id,
      items: items,
      totalPrice: (data['totalPrice'] ?? 0).toDouble(),
      status: data['status'] ?? '',
      shippingAddress: data['shippingAddress'] != null
          ? Map<String, dynamic>.from(data['shippingAddress'])
          : null,
      createdAt: createdTs?.toDate() ?? DateTime.now(),
      updatedAt: updatedTs?.toDate(),
    );
  }
}
