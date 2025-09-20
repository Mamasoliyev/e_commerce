// import 'package:curved_nav_bar/flutter_curved_bottom_nav_bar.dart';
// import 'package:e_commerce/features/home/presentations/pages/cart_page.dart';
// import 'package:e_commerce/features/home/presentations/pages/favorite_page.dart';
// import 'package:e_commerce/features/home/presentations/pages/home_page.dart';
// import 'package:e_commerce/features/profile/presentation/pages/profile_page.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';
//
// class NavigationPage extends StatefulWidget {
//   const NavigationPage({super.key});
//
//   @override
//   State<NavigationPage> createState() => _NavigationPageState();
// }
//
// class _NavigationPageState extends State<NavigationPage> {
//   int _currentIndex = 0;
//
//   final List<Widget> _pages = [
//     const HomePage(),
//     CartPage(),
//     const FavoritePage(),
//     ProfilePage(uid: FirebaseAuth.instance.currentUser?.uid ?? ""),
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: _pages[_currentIndex],
//       bottomNavigationBar: CurvedNavBar(
//         currentIndex: _currentIndex,
//         onTap: (index) {
//           setState(() => _currentIndex = index);
//         },
//         icons: const [
//           Icons.home,
//           Icons.fastfood,
//           Icons.bar_chart,
//           Icons.person,
//         ],
//         labels: const ["Home", "Food", "Stats", "Profile"],
//       ),
//     );
//   }
// }
