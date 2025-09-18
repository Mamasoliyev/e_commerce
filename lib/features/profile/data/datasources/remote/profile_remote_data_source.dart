import 'package:e_commerce/features/auth/data/models/user_model.dart';

abstract class ProfileRemoteDataSource {
  Future<UserModel> getUserProfile();
  Future<void> updateUserProfile(UserModel user);
  Future<void> logout();
}
