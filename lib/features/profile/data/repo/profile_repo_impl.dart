import 'dart:io';

import 'package:e_commerce/features/profile/data/datasources/remote/profile_remote_data_source.dart';
import 'package:e_commerce/features/profile/domain/entities/user_entity.dart';
import 'package:e_commerce/features/profile/domain/repo/profile_repo.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileRemoteDataSource remote;

  ProfileRepositoryImpl(this.remote);
@override
  Future<UserEntity> getUser(String uid) async {
    final user = await remote.getUser(uid);
    return user; // bu endi UserModel (UserEntity dan extend qilingan)
  }

  @override
  Future<void> updateUserFields(String uid, Map<String, dynamic> fields) =>
      remote.updateUserFields(uid, fields);

  @override
  Future<String> uploadProfileImage(File file, String uid) =>
      remote.uploadProfileImage(file, uid);

  @override
  Future<void> logout() => remote.logout();
}
