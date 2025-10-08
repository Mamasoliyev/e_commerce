import 'package:e_commerce/features/profile/domain/usecases/get_user_profile.dart';
import 'package:e_commerce/features/profile/domain/usecases/logout_usecase.dart';
import 'package:e_commerce/features/profile/domain/usecases/update_user_profile.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'profile_event.dart';
import 'profile_state.dart';
import '../../../domain/usecases/upload_profile_image.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final GetUser getUser;
  final UpdateUserFields updateUserFields;
  final UploadProfileImage uploadProfileImage;
  final Logout logout;

  ProfileBloc({
    required this.getUser,
    required this.updateUserFields,
    required this.uploadProfileImage,
    required this.logout
  }) : super(ProfileInitial()) {
    on<LoadProfile>((event, emit) async {
      emit(ProfileLoading());
      try {
        final user = await getUser(event.uid);
        emit(ProfileLoaded(user));
      } catch (e) {
        emit(ProfileFailure(e.toString()));
      }
    });

    on<UpdateProfileFields>((event, emit) async {
      emit(ProfileUpdating());
      try {
        await updateUserFields(event.uid, event.fields);
        // reload user after update
        final user = await getUser(event.uid);
        emit(ProfileLoaded(user));
        // emit(ProfileSuccess('Updated successfully'));
      } catch (e) {
        emit(ProfileFailure(e.toString()));
      }
    });

     on<LogoutEvent>((event, emit) async {
      await logout();
      emit(ProfileLoggedOut());
    });

    on<UploadProfileImageEvent>((event, emit) async {
      emit(ProfileImageUploading());
      try {
        final url = await uploadProfileImage(event.file, event.uid);
        // update user's photoUrl field
        await updateUserFields(event.uid, {'photoUrl': url});
        final user = await getUser(event.uid);
        emit(ProfileLoaded(user));
        emit(ProfileSuccess('Profile image updated'));
      } catch (e) {
        emit(ProfileFailure(e.toString()));
      }
    });
  }
}
