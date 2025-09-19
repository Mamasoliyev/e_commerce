import 'package:e_commerce/features/auth/presentation/pages/onboarding_page.dart';
import 'package:e_commerce/features/auth/presentation/pages/sign_in_page.dart';
import 'package:e_commerce/features/home/presentations/pages/cart_page.dart';
import 'package:e_commerce/features/home/presentations/pages/favorite_page.dart';
import 'package:e_commerce/features/home/presentations/pages/navigation_page.dart';
import 'package:e_commerce/features/home/presentations/pages/search_page.dart';
import 'package:e_commerce/features/auth/presentation/pages/splash_page.dart';
import 'package:e_commerce/features/profile/presentation/pages/profile_page.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/home/presentations/pages/home_page.dart';

final GoRouter router = GoRouter(
  initialLocation: "/splash",
  routes: [
    GoRoute(
      path: "/home",
      builder: (BuildContext context, GoRouterState state) => const HomePage(),
    ),
    GoRoute(
      path: "/card",
      builder: (BuildContext context, GoRouterState state) {
        // final id = state.pathParameters["id"]!;
        return CartPage();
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
    GoRoute(path: "/", builder: (BuildContext context, GoRouterState state) => const NavigationPage(),),
   GoRoute(
      path: "/profile",
      builder: (BuildContext context, GoRouterState state) {
        final uid = FirebaseAuth.instance.currentUser?.uid ?? "";
        return ProfilePage(uid: uid);
      },
    ),
    GoRoute(
      path: "/sign_in",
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
  ],
  
  errorBuilder: (context, state) => Scaffold(
    body: Center(
      child: Text("Page not found: ${state.uri}"),
    ),
  ),
);
