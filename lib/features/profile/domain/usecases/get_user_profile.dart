// domain/usecases/get_user_profile.dart
import 'package:e_commerce/features/profile/domain/repo/profile_repo.dart';

import '../entities/user_entity.dart';

class GetUserProfile {
  final ProfileRepository repo;
  GetUserProfile(this.repo);

  Future<UserEntity> call() => repo.getUserProfile();
}
