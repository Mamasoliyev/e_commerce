// domain/entities/order_entity.dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'order_entity.freezed.dart';

@freezed
abstract class OrderItemEntity with _$OrderItemEntity {
  const factory OrderItemEntity({
    required String productId,
    required String name,
    required double price,
    required int qty,
    String? variant,
  }) = _OrderItemEntity;
}

@freezed
abstract class OrderEntity with _$OrderEntity {
  const factory OrderEntity({
    required String orderId,
    required List<OrderItemEntity> items,
    required double totalPrice,
    required String status, // Pending / Accepted / Shipped / Delivered
    required Map<String, dynamic> shippingAddress,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _OrderEntity;
}
