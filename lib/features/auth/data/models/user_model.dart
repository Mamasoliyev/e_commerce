import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/user_entity.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

@freezed
abstract class UserModel with _$UserModel {
  const factory UserModel({
    required String uid,
    String? email,
    String? displayName,
    String? photoUrl,
    String? phoneNumber,
    required String createdAt, // ISO string
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  factory UserModel.fromEntity(UserEntity entity) => UserModel(
    uid: entity.uid,
    email: entity.email,
    displayName: entity.displayName,
    photoUrl: entity.photoUrl,
    phoneNumber: entity.phoneNumber,
    createdAt: entity.createdAt.toUtc().toIso8601String(),
  );
}

extension UserModelX on UserModel {
  UserEntity toEntity() => UserEntity(
    uid: uid,
    email: email,
    displayName: displayName,
    photoUrl: photoUrl,
    phoneNumber: phoneNumber,
    createdAt: DateTime.parse(createdAt).toUtc(),
  );
}
