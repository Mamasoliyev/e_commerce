import 'package:e_commerce/features/profile/domain/entities/user_entity.dart';
import 'package:equatable/equatable.dart';

abstract class ProfileState extends Equatable {
  @override
  List<Object?> get props => [];
}

class ProfileInitial extends ProfileState {}

class ProfileLoading extends ProfileState {}

class ProfileLoaded extends ProfileState {
  final UserEntity user;
  ProfileLoaded(this.user);

  @override
  List<Object?> get props => [user];
}

class ProfileUpdating extends ProfileState {}

class ProfileImageUploading extends ProfileState {}

class ProfileSuccess extends ProfileState {
  final String message;
  ProfileSuccess(this.message);

  @override
  List<Object?> get props => [message];
}

class ProfileFailure extends ProfileState {
  final String error;
  ProfileFailure(this.error);

  @override
  List<Object?> get props => [error];
}
class ProfileLoggedOut extends ProfileState {}
