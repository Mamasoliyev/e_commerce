import 'package:e_commerce/features/home/presentations/bloc/cart_bloc/cart_block.dart';
import 'package:get_it/get_it.dart';

import '../bloc/theme_bloc/app_theme_cubit.dart';

final GetIt lc = GetIt.instance;

Future<void> init() async {
  lc.registerLazySingleton<ThemeCubit>(() => ThemeCubit());
  lc.registerLazySingleton<CartBloc>(() => CartBloc());
}
