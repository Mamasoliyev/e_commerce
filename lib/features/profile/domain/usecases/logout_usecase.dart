// domain/usecases/logout.dart
import 'package:e_commerce/features/profile/domain/repo/profile_repo.dart';


class Logout {
  final ProfileRepository repo;
  Logout(this.repo);

  Future<void> call() => repo.logout();
}
