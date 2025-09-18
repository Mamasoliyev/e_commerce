// // data/repositories/profile_repository_impl.dart
// import 'package:e_commerce/features/profile/data/datasources/remote/profile_remote_data_source.dart';
// import 'package:e_commerce/features/profile/domain/repo/profile_repo.dart';

// import '../../domain/entities/user_entity.dart';
// import '../models/user_model.dart';

// class ProfileRepositoryImpl implements ProfileRepository {
//   final ProfileRemoteDataSource remote;

//   ProfileRepositoryImpl(this.remote);

//   @override
//   Future<UserEntity> getUserProfile() => remote.getUserProfile();

//   @override
//   Future<void> updateUserProfile(UserEntity user) =>
//       remote.updateUserProfile(user as UserModel);

//   @override
//   Future<void> logout() => remote.logout();
// }
