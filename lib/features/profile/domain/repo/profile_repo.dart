// domain/repositories/profile_repository.dart
import '../entities/user_entity.dart';

abstract class ProfileRepository {
  Future<UserEntity> getUserProfile();
  Future<void> updateUserProfile(UserEntity user);
  Future<void> logout();
}
