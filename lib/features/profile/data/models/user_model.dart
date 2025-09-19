// lib/features/profile/data/models/user_model.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:e_commerce/features/profile/domain/entities/user_entity.dart';
import 'order_model.dart';

class UserModel extends UserEntity {
  const UserModel({
    required super.uid,
    required super.name,
    required super.email,
    required super.phone,
    required super.photoUrl,
    required super.addresses,
    required super.wishlist,
    required super.isBlocked,
    super.createdAt, // ✅ optional bo‘ldi
    required super.orders,
  });

  /// Firestore’dan o‘qish
  factory UserModel.fromDoc(
    DocumentSnapshot doc, {
    List<OrderModel>? ordersFromSub,
  }) {
    final data = doc.data() as Map<String, dynamic>? ?? {};

    // createdAtni turiga qarab parse qilish
    DateTime? createdAt;
    final rawCreated = data['createdAt'];
    if (rawCreated is Timestamp) {
      createdAt = rawCreated.toDate();
    } else if (rawCreated is String) {
      createdAt = DateTime.tryParse(rawCreated);
    } else if (rawCreated is int) {
      createdAt = DateTime.fromMillisecondsSinceEpoch(rawCreated);
    } else {
      createdAt = null;
    }

    return UserModel(
      uid: doc.id,
      name: data['name'] ?? '',
      email: data['email'] ?? '',
      phone: data['phone'] ?? '',
      photoUrl: data['photoUrl'] ?? '',
      addresses: List.from(data['addresses'] ?? []),
      wishlist: List<String>.from(data['wishlist'] ?? []),
      isBlocked: data['isBlocked'] ?? false,
      createdAt: createdAt,
      orders: ordersFromSub ?? [],
    );
  }

  /// Firestore’ga yozish
  Map<String, dynamic> toMap() {
    return {
      "name": name,
      "email": email,
      "phone": phone,
      "photoUrl": photoUrl,
      "addresses": addresses,
      "wishlist": wishlist,
      "isBlocked": isBlocked,
      "createdAt": createdAt != null
          ? Timestamp.fromDate(createdAt!)
          : FieldValue.serverTimestamp(),
    };
  }
}
