// // data/models/user_model.dart
// import 'package:freezed_annotation/freezed_annotation.dart';
// import '../../domain/entities/user_entity.dart';
// import 'order_model.dart';

// part 'user_model.freezed.dart';
// part 'user_model.g.dart';

// @freezed
// abstract class AddressModel with _$AddressModel implements AddressEntity {
//   const factory AddressModel({
//     required String label,
//     required String street,
//     required String city,
//     required String zip,
//     required bool isDefault,
//   }) = _AddressModel;

//   factory AddressModel.fromJson(Map<String, dynamic> json) =>
//       _$AddressModelFromJson(json);
// }

// @freezed
// abstract class UserModel with _$UserModel implements UserEntity {
//   const factory UserModel({
//     required String uid,
//     required String name,
//     required String email,
//     required String phone,
//     String? photoUrl,
//     required List<AddressModel> addresses,
//     required List<String> wishlist,
//     required DateTime createdAt,
//     required bool isBlocked,
//     List<OrderModel>? orders,
//   }) = _UserModel;

//   factory UserModel.fromJson(Map<String, dynamic> json, String uid) {
//     return UserModel(
//       uid: uid,
//       name: json['name'] ?? '',
//       email: json['email'] ?? '',
//       phone: json['phone'] ?? '',
//       photoUrl: json['photoUrl'],
//       addresses: (json['addresses'] as List<dynamic>? ?? [])
//           .map((e) => AddressModel.fromJson(Map<String, dynamic>.from(e)))
//           .toList(),
//       wishlist: List<String>.from(json['wishlist'] ?? []),
//       createdAt: (json['createdAt'] as Timestamp).toDate(),
//       isBlocked: json['isBlocked'] ?? false,
//       // orders Firestore subcollectiondan keyin olinadi
//     );
//   }

//   Map<String, dynamic> toJson() => {
//     'name': name,
//     'email': email,
//     'phone': phone,
//     'photoUrl': photoUrl,
//     'addresses': addresses.map((a) => a.toJson()).toList(),
//     'wishlist': wishlist,
//     'createdAt': createdAt,
//     'isBlocked': isBlocked,
//   };
// }
