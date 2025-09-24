import 'dart:io';

import 'package:e_commerce/features/profile/domain/repo/profile_repo.dart';

class UploadProfileImage {
  final ProfileRepository repository;

  UploadProfileImage(this.repository);

  Future<String> call(File file, String uid) async {
    return await repository.uploadProfileImage(file, uid);
  }
}
