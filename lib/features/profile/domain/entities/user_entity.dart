// lib/features/profile/domain/entities/user_entity.dart
import 'package:equatable/equatable.dart';
import 'order_entity.dart';

class UserEntity extends Equatable {
  final String uid;
  final String name;
  final String email;
  final String phone;
  final String photoUrl;
  final List<dynamic> addresses; // kelajakda AddressEntity qilsa ham bo‘ladi
  final List<String> wishlist;
  final bool isBlocked;
  final DateTime? createdAt; // nullable
  final List<OrderEntity> orders;

  const UserEntity({
    required this.uid,
    required this.name,
    required this.email,
    required this.phone,
    required this.photoUrl,
    required this.addresses,
    required this.wishlist,
    required this.isBlocked,
    this.createdAt, // optional
    required this.orders,
  });

  @override
  List<Object?> get props => [
    uid,
    name,
    email,
    phone,
    photoUrl,
    addresses,
    wishlist,
    isBlocked,
    createdAt,
    orders,
  ];
}
