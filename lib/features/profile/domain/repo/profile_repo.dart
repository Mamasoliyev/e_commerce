import 'dart:io';

import 'package:e_commerce/features/profile/domain/entities/user_entity.dart';

abstract class ProfileRepository {
  Future<UserEntity> getUser(String uid);
  Future<void> updateUserFields(String uid, Map<String, dynamic> fields);
  Future<String> uploadProfileImage(File file, String uid); // we'll import File in impl layer
  Future<void> logout();
}
