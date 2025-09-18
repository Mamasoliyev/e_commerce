// presentation/bloc/profile_event.dart
import '../../domain/entities/user_entity.dart';

abstract class ProfileEvent {}

class LoadProfile extends ProfileEvent {}

class UpdateProfile extends ProfileEvent {
  final UserEntity user;
  UpdateProfile(this.user);
}

class LogoutEvent extends ProfileEvent {}
