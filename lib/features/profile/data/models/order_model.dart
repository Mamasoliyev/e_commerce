// // data/models/order_model.dart
// import 'package:freezed_annotation/freezed_annotation.dart';
// import '../../domain/entities/order_entity.dart';

// part 'order_model.freezed.dart';
// part 'order_model.g.dart';

// @freezed
// abstract class OrderItemModel with _$OrderItemModel implements OrderItemEntity {
//   const factory OrderItemModel({
//     required String productId,
//     required String name,
//     required double price,
//     required int qty,
//     String? variant,
//   }) = _OrderItemModel;

//   factory OrderItemModel.fromJson(Map<String, dynamic> json) =>
//       _$OrderItemModelFromJson(json);
// }

// @freezed
// abstract class OrderModel with _$OrderModel implements OrderEntity {
//   const factory OrderModel({
//     required String orderId,
//     required List<OrderItemModel> items,
//     required double totalPrice,
//     required String status,
//     required Map<String, dynamic> shippingAddress,
//     required DateTime createdAt,
//     required DateTime updatedAt,
//   }) = _OrderModel;

//   factory OrderModel.fromJson(Map<String, dynamic> json, String orderId) {
//     return OrderModel(
//       orderId: orderId,
//       items: (json['items'] as List<dynamic>? ?? [])
//           .map((e) => OrderItemModel.fromJson(Map<String, dynamic>.from(e)))
//           .toList(),
//       totalPrice: (json['totalPrice'] as num).toDouble(),
//       status: json['status'],
//       shippingAddress: Map<String, dynamic>.from(json['shippingAddress'] ?? {}),
//       createdAt: (json['createdAt'] as Timestamp).toDate(),
//       updatedAt: (json['updatedAt'] as Timestamp).toDate(),
//     );
//   }

//   Map<String, dynamic> toJson() => {
//     'items': items.map((i) => i.toJson()).toList(),
//     'totalPrice': totalPrice,
//     'status': status,
//     'shippingAddress': shippingAddress,
//     'createdAt': createdAt,
//     'updatedAt': updatedAt,
//   };
// }
