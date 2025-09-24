import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:e_commerce/features/auth/domain/usecases/sign_out_usecase.dart';
import 'package:e_commerce/features/home/data/datasources/home_remote_data_source.dart';
import 'package:e_commerce/features/home/data/repositories/home_repository_impl.dart';
import 'package:e_commerce/features/home/domain/usecases/get_home_data.dart';
import 'package:e_commerce/features/home/presentations/bloc/home_bloc.dart';
import 'package:e_commerce/features/profile/data/datasources/remote/profile_remote_data_source.dart';
import 'package:e_commerce/features/profile/data/datasources/remote/profile_remote_data_source_impl.dart';
import 'package:e_commerce/features/profile/data/repo/profile_repo_impl.dart';
import 'package:e_commerce/features/profile/domain/repo/profile_repo.dart';
import 'package:e_commerce/features/profile/domain/usecases/get_user_profile.dart';
import 'package:e_commerce/features/profile/domain/usecases/logout_usecase.dart';
import 'package:e_commerce/features/profile/domain/usecases/update_user_profile.dart';
import 'package:e_commerce/features/profile/domain/usecases/upload_profile_image.dart';
import 'package:e_commerce/features/profile/presentation/blocs/profile_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:get_it/get_it.dart';
import 'features/auth/data/datasources/firebase_auth_datasource.dart';
import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/domain/repositories/auth_repository.dart';
import 'features/auth/domain/usecases/sign_in_with_apple_usecase.dart';
import 'features/auth/domain/usecases/sign_in_with_email_usecase.dart';
import 'features/auth/domain/usecases/sign_in_with_facebook_usecase.dart';
import 'features/auth/domain/usecases/sign_in_with_google_usecase.dart';
import 'features/auth/domain/usecases/sign_in_with_phone_usecase.dart';
import 'features/auth/domain/usecases/sign_up_with_email_usecase.dart';
import 'features/auth/domain/usecases/verify_sms_code_usecase.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';
import 'features/home/domain/repositories/home_repository.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Firebase
  sl.registerLazySingleton<FirebaseAuth>(() => FirebaseAuth.instance);
  sl.registerLazySingleton<FirebaseFirestore>(() => FirebaseFirestore.instance);
  sl.registerLazySingleton<FirebaseStorage>(() => FirebaseStorage.instance);

  // Datasource
  sl.registerLazySingleton<FirebaseAuthDatasource>(
    () => FirebaseAuthDatasource(
      auth: sl<FirebaseAuth>(),
      firestore: sl<FirebaseFirestore>(),
    ),
  );

  // Repository
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(sl<FirebaseAuthDatasource>()),
  );

  // Usecases
  sl.registerLazySingleton(() => SignInWithEmail(sl<AuthRepository>()));
  sl.registerLazySingleton(() => SignUpWithEmail(sl<AuthRepository>()));
  sl.registerLazySingleton(() => SignInWithGoogle(sl<AuthRepository>()));
  sl.registerLazySingleton(() => SignInWithFacebook(sl<AuthRepository>()));
  sl.registerLazySingleton(() => SignInWithApple(sl<AuthRepository>()));
  sl.registerLazySingleton(() => SignInWithPhone(sl<AuthRepository>()));
  sl.registerLazySingleton(() => VerifySmsCode(sl<AuthRepository>()));
  sl.registerLazySingleton(() => SignOut(sl<AuthRepository>()));

  // Bloc
  sl.registerFactory(
    () => AuthBloc(
      signInWithEmail: sl(),
      signUpWithEmail: sl(),
      signInWithGoogle: sl(),
      signInWithFacebook: sl(),
      signInWithApple: sl(),
      signInWithPhone: sl(),
      verifySmsCode: sl(),
      signOut: sl(),
    ),
  );

  // Home DataSource
  sl.registerLazySingleton<HomeRemoteDataSource>(
    () => HomeRemoteDataSource(sl<FirebaseFirestore>()),
  );

  // Home Repository
  sl.registerLazySingleton<HomeRepository>(
    () => HomeRepositoryImpl(sl<HomeRemoteDataSource>()),
  );

  // Usecase
  sl.registerLazySingleton(() => GetHomeData(sl<HomeRepository>()));

  // Bloc
  sl.registerFactory(() => HomeBloc(sl<GetHomeData>()));

  // Profile DataSource
  sl.registerLazySingleton<ProfileRemoteDataSource>(
    () => ProfileRemoteDataSourceImpl(
      sl<FirebaseFirestore>(),
      sl<FirebaseAuth>(),
      sl<FirebaseStorage>(),
    ),
  );

  // Profile Repository
  sl.registerLazySingleton<ProfileRepository>(
    () => ProfileRepositoryImpl(sl<ProfileRemoteDataSource>()),
  );

  // Usecase
  sl.registerLazySingleton(() => GetUser(sl<ProfileRepository>()));
  sl.registerLazySingleton(() => UpdateUserFields(sl<ProfileRepository>()));
  sl.registerLazySingleton(() => UploadProfileImage(sl<ProfileRepository>()));
  sl.registerLazySingleton(() => Logout(sl<ProfileRepository>()));

  // Bloc
  sl.registerFactory(
    () => ProfileBloc(
      getUser: sl(),
      logout: sl(),
      updateUserFields: sl(),
      uploadProfileImage: sl(),
    ),
  );
}
