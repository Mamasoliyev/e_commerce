import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:e_commerce/core/bloc/theme_bloc/app_theme_cubit.dart';
import 'package:e_commerce/features/auth/domain/usecases/sign_out_usecase.dart';
import 'package:e_commerce/features/home/data/datasources/home_remote_data_source.dart';
import 'package:e_commerce/features/home/data/datasources/home_remote_data_source_impl.dart';
import 'package:e_commerce/features/home/data/datasources/review_remote_data_source%20(2).dart';
import 'package:e_commerce/features/home/data/repositories/home_repository_impl.dart';
import 'package:e_commerce/features/home/domain/usecases/cart_usecases/get_cart_usecase.dart';
import 'package:e_commerce/features/home/domain/usecases/home_usecases/get_home_data.dart';
import 'package:e_commerce/features/home/domain/usecases/wishlist_usecases/get_wishlist.dart';
import 'package:e_commerce/features/home/domain/usecases/wishlist_usecases/toggle_wishlist.dart';
import 'package:e_commerce/features/home/presentations/bloc/cart_bloc/cart_bloc.dart';
import 'package:e_commerce/features/home/presentations/bloc/home_bloc/home_bloc.dart';
import 'package:e_commerce/features/home/presentations/bloc/wishlist_bloc/wishlist_bloc.dart';
import 'package:e_commerce/features/profile/data/datasources/remote/profile_remote_data_source.dart';
import 'package:e_commerce/features/profile/data/datasources/remote/profile_remote_data_source_impl.dart';
import 'package:e_commerce/features/profile/data/repo/profile_repo_impl.dart';
import 'package:e_commerce/features/profile/domain/repo/profile_repo.dart';
import 'package:e_commerce/features/profile/domain/usecases/get_user_profile.dart';
import 'package:e_commerce/features/profile/domain/usecases/logout_usecase.dart';
import 'package:e_commerce/features/profile/domain/usecases/update_user_profile.dart';
import 'package:e_commerce/features/profile/domain/usecases/upload_profile_image.dart';
import 'package:e_commerce/features/profile/presentation/blocs/profile_bloc/profile_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:get_it/get_it.dart';

// Auth
import '../../features/auth/data/datasources/firebase_auth_datasource.dart';
import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/domain/usecases/sign_in_with_apple_usecase.dart';
import '../../features/auth/domain/usecases/sign_in_with_email_usecase.dart';
import '../../features/auth/domain/usecases/sign_in_with_facebook_usecase.dart';
import '../../features/auth/domain/usecases/sign_in_with_google_usecase.dart';
import '../../features/auth/domain/usecases/sign_in_with_phone_usecase.dart';
import '../../features/auth/domain/usecases/sign_up_with_email_usecase.dart';
import '../../features/auth/domain/usecases/verify_sms_code_usecase.dart';
import '../../features/auth/presentation/bloc/auth_bloc.dart';

// Home
import '../../features/home/domain/repositories/home_repository.dart';

// Wishlist


// Review (new)
import '../../features/home/data/repositories/review_repository_impl.dart';
import '../../features/home/domain/repositories/review_repository.dart';
import '../../features/home/domain/usecases/review_usecases/add_review.dart';
import '../../features/home/domain/usecases/review_usecases/get_reviews.dart';
import '../../features/home/presentations/bloc/review_bloc/review_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Theme
  sl.registerLazySingleton<ThemeCubit>(() => ThemeCubit());

  // Firebase
  sl.registerLazySingleton<FirebaseAuth>(() => FirebaseAuth.instance);
  sl.registerLazySingleton<FirebaseFirestore>(() => FirebaseFirestore.instance);
  sl.registerLazySingleton<FirebaseStorage>(() => FirebaseStorage.instance);

  // ========== AUTH ==========
  sl.registerLazySingleton<FirebaseAuthDatasource>(
    () => FirebaseAuthDatasource(
      auth: sl<FirebaseAuth>(),
      firestore: sl<FirebaseFirestore>(),
    ),
  );

  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(sl<FirebaseAuthDatasource>()),
  );

  // Auth Usecases
  sl.registerLazySingleton(() => SignInWithEmail(sl<AuthRepository>()));
  sl.registerLazySingleton(() => SignUpWithEmail(sl<AuthRepository>()));
  sl.registerLazySingleton(() => SignInWithGoogle(sl<AuthRepository>()));
  // sl.registerLazySingleton(() => SignInWithFacebook(sl<AuthRepository>()));
  sl.registerLazySingleton(() => SignInWithApple(sl<AuthRepository>()));
  sl.registerLazySingleton(() => SignInWithPhone(sl<AuthRepository>()));
  sl.registerLazySingleton(() => VerifySmsCode(sl<AuthRepository>()));
  sl.registerLazySingleton(() => SignOut(sl<AuthRepository>()));

  // Auth Bloc
  sl.registerFactory(
    () => AuthBloc(
      signInWithEmail: sl(),
      signUpWithEmail: sl(),
      signInWithGoogle: sl(),
      // signInWithFacebook: sl(),
      signInWithApple: sl(),
      signInWithPhone: sl(),
      verifySmsCode: sl(),
      signOut: sl(),
    ),
  );

  // ========== HOME ==========
  sl.registerLazySingleton<HomeRemoteDataSource>(
    () => HomeRemoteDataSourceImpl(sl<FirebaseFirestore>()),
  );

  sl.registerLazySingleton<HomeRepository>(
    () => HomeRepositoryImpl(sl<HomeRemoteDataSource>()),
  );

  sl.registerLazySingleton(() => GetHomeData(sl<HomeRepository>()));

  sl.registerFactory(() => HomeBloc(sl<GetHomeData>()));

  // ========== PROFILE ==========
  sl.registerLazySingleton<ProfileRemoteDataSource>(
    () => ProfileRemoteDataSourceImpl(
      sl<FirebaseFirestore>(),
      sl<FirebaseAuth>(),
      sl<FirebaseStorage>(),
    ),
  );

  sl.registerLazySingleton<ProfileRepository>(
    () => ProfileRepositoryImpl(sl<ProfileRemoteDataSource>()),
  );

  sl.registerLazySingleton(() => GetUser(sl<ProfileRepository>()));
  sl.registerLazySingleton(() => UpdateUserFields(sl<ProfileRepository>()));
  sl.registerLazySingleton(() => UploadProfileImage(sl<ProfileRepository>()));
  sl.registerLazySingleton(() => Logout(sl<ProfileRepository>()));

  sl.registerFactory(
    () => ProfileBloc(
      getUser: sl<GetUser>(),
      logout: sl<Logout>(),
      updateUserFields: sl<UpdateUserFields>(),
      uploadProfileImage: sl<UploadProfileImage>(),
    ),
  );

  // ========== WISHLIST ==========
  // Usecases
  sl.registerLazySingleton(() => GetWishlist(sl<HomeRepository>()));
  sl.registerLazySingleton(() => ToggleWishlist(sl<HomeRepository>()));

  // Bloc
  sl.registerFactory(
    () => WishlistBloc(
      sl<GetWishlist>(),
      sl<ToggleWishlist>(),
    ),
  );

  // ========== CART ==========
  // Usecases
  sl.registerLazySingleton(() => GetCart(sl<HomeRepository>()));
  sl.registerLazySingleton(() => AddToCart(sl<HomeRepository>()));
  sl.registerLazySingleton(() => RemoveFromCart(sl<HomeRepository>()));
  sl.registerLazySingleton(() => UpdateCartQty(sl<HomeRepository>()));
  sl.registerLazySingleton(() => ClearCart(sl<HomeRepository>()));

  // Bloc
  sl.registerFactory(
    () => CartBloc(
      getCart: sl<GetCart>(),
      addToCart: sl<AddToCart>(),
      updateCartQty: sl<UpdateCartQty>(),
      removeFromCart: sl<RemoveFromCart>(),
      clearCart: sl<ClearCart>(),
    ),
  );

  // ========== REVIEW ==========
  // DataSource
  sl.registerLazySingleton<ReviewRemoteDataSource>(
    () => ReviewRemoteDataSourceImpl(sl<FirebaseFirestore>()),
  );

  // Repository
  sl.registerLazySingleton<ReviewRepository>(
    () => ReviewRepositoryImpl(sl<ReviewRemoteDataSource>()),
  );

  // Usecases
  sl.registerLazySingleton(() => AddReview(sl<ReviewRepository>()));
  sl.registerLazySingleton(() => GetReviews(sl<ReviewRepository>()));

  // Bloc
  sl.registerFactory(
    () => ReviewBloc(
      addReview: sl<AddReview>(),
      getReviews: sl<GetReviews>(),
    ),
  );
}
