import 'package:e_commerce/features/home/presentations/pages/cart_page.dart';
import 'package:e_commerce/features/home/presentations/pages/favorite_page.dart';
import 'package:e_commerce/features/home/presentations/pages/home_page.dart';
import 'package:e_commerce/features/profile/presentation/pages/profile_page.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';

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

  // final List<String> _titles = ["Home", "Cart", "Favorite", "Profile"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   title: Text(_titles[_currentIndex]),
      // ),
      body: IndexedStack(
        index: _currentIndex,
        children: [..._pages],
      ),
      bottomNavigationBar: AnimatedBottomNavigationBar(
        icons: const [
          Icons.home,
          Icons.card_giftcard,
          Icons.favorite,
          Icons.person,
        ],
        activeIndex: _currentIndex,
        gapLocation: GapLocation.none,
        notchSmoothness: NotchSmoothness.defaultEdge,
        leftCornerRadius: 32,
        rightCornerRadius: 32,
        onTap: (index) {
          setState(() => _currentIndex = index);
        },
        activeColor: Colors.blue,
        inactiveColor: Colors.grey,
        backgroundColor: Colors.black,
      ),
    );
  }
}
