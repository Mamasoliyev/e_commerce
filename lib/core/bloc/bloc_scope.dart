import 'package:e_commerce/core/bloc/theme_bloc/app_theme_cubit.dart';
import 'package:e_commerce/core/di/injection.dart';
import 'package:e_commerce/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:e_commerce/features/home/presentations/bloc/cart_bloc/cart_block.dart';
import 'package:e_commerce/features/home/presentations/bloc/home_bloc/home_bloc.dart';
import 'package:e_commerce/features/home/presentations/bloc/wishlist_bloc/wishlist_bloc.dart';
import 'package:e_commerce/features/profile/presentation/blocs/profile_bloc.dart';
import 'package:e_commerce/injection_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BlocScope extends StatelessWidget {
  final Widget child;

  const BlocScope({super.key, required this.child});
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => lc<ThemeCubit>()),
        BlocProvider(create: (context) => sl<AuthBloc>()),
        BlocProvider(create: (context) => sl<HomeBloc>()),
        BlocProvider(create: (context) => sl<ProfileBloc>()),
        BlocProvider(create: (context) => lc<CartBloc>()),
        BlocProvider(create: (context) => sl<WishlistBloc>()),

      ],
      child: child,
    );
  }
}
