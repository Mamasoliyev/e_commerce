import 'package:e_commerce/features/auth/presentation/pages/onboarding_page.dart';
import 'package:e_commerce/features/auth/presentation/pages/phone_number_page.dart';
import 'package:e_commerce/features/auth/presentation/pages/sign_in_page.dart';
import 'package:e_commerce/features/home_page/presentations/pages/card_page.dart';
import 'package:e_commerce/features/home_page/presentations/pages/favorite_page.dart';
import 'package:e_commerce/features/home_page/presentations/pages/profile_page.dart';
import 'package:e_commerce/features/home_page/presentations/pages/search_page.dart';
import 'package:e_commerce/features/home_page/presentations/pages/splash_page.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/home_page/presentations/pages/home_page.dart';

final GoRouter router = GoRouter(
  initialLocation: "/splash",
  routes: [
    GoRoute(
      path: "/",
      builder: (BuildContext context, GoRouterState state) => const HomePage(),
    ),
    GoRoute(
      path: "/card/:id",
      builder: (BuildContext context, GoRouterState state) {
        // final id = state.pathParameters["id"]!;
        return CardPage();
      },
    ),
    GoRoute(
      path: "/search",
      builder: (BuildContext context, GoRouterState state) => const SearchPage(),
    ),
    GoRoute(
      path: "/favorite",
      builder: (BuildContext context, GoRouterState state) => const FavoritePage(),
    ),
    GoRoute(
      path: "/profile",
      builder: (BuildContext context, GoRouterState state) => const ProfilePage(),
    ),
    GoRoute(
      path: "/sign-in",
      builder: (BuildContext context, GoRouterState state) => const SignInPage(),
    ),
     GoRoute(
      path: "/sign-up",
      builder: (BuildContext context, GoRouterState state) => const SignInPage(),
    ),
    GoRoute(
      path: "/onboarding",
      builder: (BuildContext context, GoRouterState state) => const OnboardingPage(),
    ),
    GoRoute(
      path: "/splash",
      builder: (BuildContext context, GoRouterState state) => const SplashPage(),
    ),
    GoRoute(
      path: "/phone",
      builder: (BuildContext context, GoRouterState state) => const PhoneNumberPage(),
    ),
  ],
  
  errorBuilder: (context, state) => Scaffold(
    body: Center(
      child: Text("Page not found: ${state.uri}"),
    ),
  ),
);
