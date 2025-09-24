import 'dart:io';

import 'package:e_commerce/features/profile/data/models/order_model.dart';
import 'package:e_commerce/features/profile/domain/entities/user_entity.dart';


abstract class ProfileRemoteDataSource {
  Future<UserEntity> getUser(String uid);
  Future<void> updateUserFields(String uid, Map<String, dynamic> fields);
  Future<String> uploadProfileImage(
    File file,
    String uid,
  ); // returns download URL
  Future<List<OrderModel>> getUserOrders(String uid);

  Future<void> logout();

}
