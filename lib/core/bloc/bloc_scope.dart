import 'package:e_commerce/core/bloc/theme_bloc/app_theme_cubit.dart';
import 'package:e_commerce/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:e_commerce/features/home/presentations/bloc/cart_bloc/cart_bloc.dart';
import 'package:e_commerce/features/home/presentations/bloc/home_bloc/home_bloc.dart';
import 'package:e_commerce/features/home/presentations/bloc/review_bloc/review_bloc.dart';
import 'package:e_commerce/features/home/presentations/bloc/wishlist_bloc/wishlist_bloc.dart';
import 'package:e_commerce/features/home/presentations/pages/cart_page.dart';
import 'package:e_commerce/features/profile/presentation/blocs/map_bloc/map_bloc.dart';
import 'package:e_commerce/features/profile/presentation/blocs/profile_bloc/profile_bloc.dart';
import 'package:e_commerce/core/di/injection_container.dart';
import 'package:e_commerce/features/profile/presentation/pages/map_repository.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BlocScope extends StatelessWidget {
  final Widget child;

  BlocScope({super.key, required this.child});
  final uid = FirebaseAuth.instance.currentUser?.uid;
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => sl<ThemeCubit>()),
        BlocProvider(create: (context) => sl<AuthBloc>()),
        BlocProvider(create: (context) => sl<HomeBloc>()),
        BlocProvider(create: (context) => sl<ProfileBloc>()),
        BlocProvider(create: (context) => sl<WishlistBloc>()),
        BlocProvider(
          create: (context) => sl<CartBloc>()..add(LoadCart(uid??'')),
          child: CartPage(),
        ),
        BlocProvider(create: (context) => sl<ReviewBloc>()),
        BlocProvider(create: (context) => MapBloc(MapRepository())),

      ],
      child: child,
    );
  }
}
