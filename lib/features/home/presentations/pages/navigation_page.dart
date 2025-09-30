import 'package:e_commerce/core/style/app_color.dart';
import 'package:e_commerce/features/home/presentations/pages/cart_page.dart';
import 'package:e_commerce/features/home/presentations/pages/favorite_page.dart';
import 'package:e_commerce/features/home/presentations/pages/home_page.dart';
import 'package:e_commerce/features/profile/presentation/pages/profile_page.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class NavigationPage extends StatefulWidget {
  const NavigationPage({super.key});

  @override
  State<NavigationPage> createState() => _NavigationPageState();
}

class _NavigationPageState extends State<NavigationPage> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const HomePage(),
    CartPage(),
    FavoritePage(),
    ProfilePage(uid: FirebaseAuth.instance.currentUser?.uid ?? ""),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _currentIndex,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.productBlue,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        elevation: 0,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined, size: 26),
            activeIcon: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.home, size: 26),
                SizedBox(height: 4),
                Icon(Icons.circle, size: 8),
              ],
            ),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart_outlined, size: 26),
            activeIcon: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.shopping_cart, size: 26),
                SizedBox(height: 4),
                Icon(Icons.circle, size: 8),
              ],
            ),
            label: '',
          ),
          // BottomNavigationBarItem(
          //   icon: Icon(Icons.messenger_outline, size: 26),
          //   activeIcon: Column(
          //     mainAxisSize: MainAxisSize.min,
          //     children: [
          //       Icon(Icons.messenger_outline, size: 26, color: AppColors.primary),
          //       SizedBox(height: 4),
          //       Icon(Icons.circle, size: 8, color: AppColors.primary),
          //     ],
          //   ),
          //   label: '',
          // ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border, size: 26),
            activeIcon: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.favorite, size: 26),
                SizedBox(height: 4),
                Icon(Icons.circle, size: 8),
              ],
            ),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline, size: 26),
            activeIcon: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.person, size: 26),
                SizedBox(height: 4),
                Icon(Icons.circle, size: 8),
              ],
            ),
            label: '',
          ),
        ],
      ),
    );
  }
}
