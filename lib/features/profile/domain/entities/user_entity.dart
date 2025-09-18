// domain/entities/user_entity.dart
import 'package:freezed_annotation/freezed_annotation.dart';
import 'order_entity.dart';

part 'user_entity.freezed.dart';

@freezed
abstract class AddressEntity with _$AddressEntity {
  const factory AddressEntity({
    required String label,
    required String street,
    required String city,
    required String zip,
    required bool isDefault,
  }) = _AddressEntity;
}

@freezed
abstract class UserEntity with _$UserEntity {
  const factory UserEntity({
    required String uid,
    required String name,
    required String email,
    required String phone,
    String? photoUrl,
    required List<AddressEntity> addresses,
    required List<String> wishlist,
    required DateTime createdAt,
    required bool isBlocked,
    // Subcollection (orders) firestore’dan alohida olinadi
    List<OrderEntity>? orders,
  }) = _UserEntity;
}
