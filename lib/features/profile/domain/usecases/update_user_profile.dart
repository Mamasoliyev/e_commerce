
import 'package:e_commerce/features/profile/domain/repo/profile_repo.dart';

class UpdateUserFields {
  final ProfileRepository repository;

  UpdateUserFields(this.repository);

  Future<void> call(String uid, Map<String, dynamic> fields) async {
    await repository.updateUserFields(uid, fields);
  }
}
