// presentation/bloc/profile_bloc.dart
import 'package:e_commerce/features/profile/domain/usecases/logout_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_user_profile.dart';
import '../../domain/usecases/update_user_profile.dart';
import 'profile_event.dart';
import 'profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final GetUserProfile getUserProfile;
  final UpdateUserProfile updateUserProfile;
  final Logout logout;

  ProfileBloc({
    required this.getUserProfile,
    required this.updateUserProfile,
    required this.logout,
  }) : super(ProfileInitial()) {
    on<LoadProfile>((event, emit) async {
      emit(ProfileLoading());
      try {
        final user = await getUserProfile();
        emit(ProfileLoaded(user));
      } catch (e) {
        emit(ProfileError(e.toString()));
      }
    });

    on<UpdateProfile>((event, emit) async {
      emit(ProfileLoading());
      try {
        await updateUserProfile(event.user);
        emit(ProfileUpdated());
        final user = await getUserProfile();
        emit(ProfileLoaded(user));
      } catch (e) {
        emit(ProfileError(e.toString()));
      }
    });

    on<LogoutEvent>((event, emit) async {
      await logout();
      emit(ProfileLoggedOut());
    });
  }
}
