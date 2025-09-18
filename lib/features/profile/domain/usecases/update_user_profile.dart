// domain/usecases/update_user_profile.dart
import 'package:e_commerce/features/profile/domain/repo/profile_repo.dart';

import '../entities/user_entity.dart';

class UpdateUserProfile {
  final ProfileRepository repo;
  UpdateUserProfile(this.repo);

  Future<void> call(UserEntity user) => repo.updateUserProfile(user);
}


