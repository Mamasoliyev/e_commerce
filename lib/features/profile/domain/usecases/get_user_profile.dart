import 'package:e_commerce/features/profile/domain/entities/user_entity.dart';
import 'package:e_commerce/features/profile/domain/repo/profile_repo.dart';


class GetUser {
  final ProfileRepository repository;

  GetUser(this.repository);

  Future<UserEntity> call(String uid) async {
    return await repository.getUser(uid);
  }
}
