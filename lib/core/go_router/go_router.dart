import 'package:e_commerce/features/auth/presentation/pages/onboarding_page.dart';
import 'package:e_commerce/features/auth/presentation/pages/phone_number_page.dart';
import 'package:e_commerce/features/auth/presentation/pages/phone_sms_code_page.dart';
import 'package:e_commerce/features/auth/presentation/pages/sign_in_page.dart';
import 'package:e_commerce/features/auth/presentation/pages/sign_up_page.dart';
import 'package:e_commerce/features/home_page/presentations/pages/card_page.dart';
import 'package:e_commerce/features/home_page/presentations/pages/favorite_page.dart';
import 'package:e_commerce/features/home_page/presentations/pages/home_page.dart';
import 'package:e_commerce/features/home_page/presentations/pages/profile_page.dart';
import 'package:e_commerce/features/home_page/presentations/pages/search_page.dart';
import 'package:e_commerce/features/home_page/presentations/pages/splash_page.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';


final GoRouter router = GoRouter(
  initialLocation: "/splash",
  routes: [
    // Splash
    GoRoute(
      path: "/splash",
      builder: (context, state) => const SplashPage(),
    ),

    // Onboarding
    GoRoute(
      path: "/onboarding",
      builder: (context, state) => const OnboardingPage(),
    ),

    // Sign In (Phone Number Input)
    GoRoute(
      path: "/sign-in",
      builder: (context, state) => const SignInPage(),
    ),
    GoRoute(
      path: "/sign-up",
      builder: (context, state) => const SignUpPage(),
    ),
     GoRoute(
      path: "/phone",
      builder: (context, state) => PhoneNumberPage(),
    ),


    // SMS Code Page (verificationId bilan)
    GoRoute(
      path: "/sms-code",
      builder: (context, state) {
        final verificationId = state.extra as String?;
        if (verificationId == null) {
          return const Scaffold(
            body: Center(child: Text("❌ Verification ID not found")),
          );
        }
        return PhoneSmsCodePage(key: ValueKey(verificationId));
      },
    ),

    // Home Page (Main Navigation)
    // GoRoute(
    //   path: "/",
    //   builder: (context, state) => const NavigationPage(),
    // ),
    GoRoute(
      path: "/home",
      builder: (context, state) => const HomePage(),
    ),
    GoRoute(
      path: "/search",
      builder: (context, state) => const SearchPage(),
    ),
    GoRoute(
      path: "/favorite",
      builder: (context, state) => const FavoritePage(),
    ),
    GoRoute(
      path: "/cart",
      builder: (context, state) => const CardPage(),
    ),

    // Profile Page (uid bilan)
    GoRoute(
      path: "/profile",
      builder: (context, state) {
        // final uid = FirebaseAuth.instance.currentUser?.uid ?? "";
        return ProfilePage();
      },
    ),
  ],

  errorBuilder: (context, state) => Scaffold(
    body: Center(
      child: Text("❌ Page not found: ${state.uri}"),
    ),
  ),
);
