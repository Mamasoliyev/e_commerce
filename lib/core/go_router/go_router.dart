import 'package:e_commerce/features/auth/presentation/pages/onboarding_page.dart';
import 'package:e_commerce/features/auth/presentation/pages/phone_number_page.dart';
import 'package:e_commerce/features/auth/presentation/pages/sign_in_page.dart';
import 'package:e_commerce/features/home/domain/entities/product.dart';
import 'package:e_commerce/features/home/presentations/pages/product_details.dart';
import 'package:e_commerce/features/home/presentations/pages/profile_page.dart';
import 'package:e_commerce/features/home/presentations/pages/search_page.dart';
import 'package:e_commerce/features/profile/presentation/pages/map_page.dart';
import 'package:e_commerce/features/profile/presentation/pages/profile_page.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/pages/phone_sms_code_page.dart';
import '../../features/auth/presentation/pages/sign_up_page.dart';
import '../../features/auth/presentation/pages/splash_page.dart';
import '../../features/home/presentations/pages/all_products_page.dart';
import '../../features/home/presentations/pages/cart_page.dart';
import '../../features/home/presentations/pages/category_products_page.dart';
import '../../features/home/presentations/pages/catigories_page.dart';
import '../../features/home/presentations/pages/favorite_page.dart';
import '../../features/home/presentations/pages/home_page.dart';
import '../../features/home/presentations/pages/navigation_page.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: "/splash",
    routes: [
      // Splash
      GoRoute(path: "/splash", builder: (context, state) => const SplashPage()),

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
      GoRoute(path: "/phone", builder: (context, state) => PhoneNumberPage()),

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

      GoRoute(path: "/home", builder: (context, state) => const HomePage()),
      GoRoute(
        path: "/search",
        builder: (context, state) {
          final products = state.extra as List<Product>;
          return SearchPage(products: products);
        },
      ),

      GoRoute(path: "/", builder: (context, state) => const NavigationPage()),
      GoRoute(
        path: "/favorite",
        builder: (context, state) => const FavoritePage(),
      ),

      GoRoute(
        path: "/profile",
        builder: (context, state) {
          final uid = FirebaseAuth.instance.currentUser?.uid ?? "";
          return ProfilePage(uid: uid);
        },
      ),
      GoRoute(
        path: '/categories',
        builder: (context, state) {
          final data = state.extra as Map<String, dynamic>;
          return CategoriesPage(
            categories: data['categories'],
            products: data['products'],
          );
        },
      ),
      GoRoute(
        path: '/category-products',
        builder: (context, state) {
          final data = state.extra as Map<String, dynamic>;
          return CategoryProductsPage(
            categoryId: data['categoryId'],
            products: data['products'],
          );
        },
      ),
      GoRoute(
        path: "/all-products",
        builder: (context, state) {
          final products = state.extra as List<Product>;
          return AllProductsPage(products: products);
        },
      ),

      GoRoute(
        path: "/product-detail",
        builder: (context, state) {
          final product = state.extra as Product?;
          if (product == null) {
            return const Scaffold(
              body: Center(child: Text("❌ Product not found")),
            );
          }
          return ProductDetails(product: product);
        },
      ),
      GoRoute(
        path: "/cart",
        builder: (context, state) {
          final product = state.extra as Product?;
          if (product == null) {
            return const CartPage();
          }
          return CartPage();
        },
      ),
      GoRoute(
        path: "/map",
        builder: (context, state) {
          return MapViewPage();
        },
      ),
      GoRoute(
        path: '/wishlist/:id',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return Scaffold(
            appBar: AppBar(title: const Text('Wishlist Page')),
            body: Center(child: Text('Wishlist ID: $id')),
          );
        },
      ),
      GoRoute(
        path: '/product/:id',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return ProductDetailsLoader(productId: id);
        },
      ),
    ],

    errorBuilder: (context, state) =>
        Scaffold(body: Center(child: Text("❌ Page not found: ${state.uri}"))),
  );
}
