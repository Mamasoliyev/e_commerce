import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final PageController _pageController = PageController();
  final HomeRepository _repo = HomeRepository();
  // late Future<List<Category>> _categoriesFuture;
  late Future<List<Product>> _productsFuture;
  int _currentPage = 0;
  Timer? _timer;

  final List<String> _images = [
    "assets/images/banner.png",
    "assets/images/banner2 .png",
    "assets/images/banner3.jpg",
  ];

  @override
  void initState() {
    super.initState();
    _startAutoScroll();
    _productsFuture = _repo.getProducts();
  }

  void _startAutoScroll() {
    _timer = Timer.periodic(const Duration(seconds: 5), (time) {
      if (_currentPage < _images.length - 1) {
        _currentPage++;
      } else {
        _currentPage = 0;
      }
      _pageController.animateToPage(
        _currentPage,
        duration: const Duration(milliseconds: 1000),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    super.dispose();
    _timer?.cancel();
    _pageController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "TechDrop",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 40,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20.h),
              SizedBox(
                height: 200.h,
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: _images.length,
                  itemBuilder: (context, index) {
                    return Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      clipBehavior: Clip.hardEdge,
                      child: Image.asset(_images[index], fit: BoxFit.cover),
                    );
                  },
                ),
              ),
              SizedBox(height: 20.h),
              Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: Text(
                    "Products",
                    style: TextStyle(
                      fontSize: 24,
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 10.h),
              FutureBuilder<List<Product>>(
                future: _productsFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(
                      child: CircularProgressIndicator.adaptive(),
                    );
                  } else if (snapshot.hasError) {
                    return Center(child: Text("Error: ${snapshot.error}"));
                  } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                    return const Center(child: Text("No products found"));
                  }

                  final products = snapshot.data!;
                  return SizedBox( // ✅ give height so horizontal scroll works
                    height: 180.h,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: products.length,
                      itemBuilder: (context, index) {
                        final product = products[index];
                        return SizedBox(
                          width: 200.w, // ✅ each card has width
                          child: Card(
                            margin: EdgeInsets.symmetric(horizontal: 8.w),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Expanded(
                                  child: Image.asset(product.image, fit: BoxFit.cover),
                                ),
                                Padding(
                                  padding: EdgeInsets.all(8.w),
                                  child: Column(
                                    children: [
                                      Text(product.name,
                                          style: TextStyle(
                                              fontWeight: FontWeight.bold, fontSize: 14.sp)),
                                      Text(
                                        "\$${product.price.toStringAsFixed(2)}",
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: Colors.green,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),

            ],
          ),
        ),
      ),
    );
  }
}

class Category {
  final String id;
  final String name;
  final String image;

  Category({required this.id, required this.name, required this.image});
}

class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final String image;
  final String categoryId;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.image,
    required this.categoryId,
  });
}

class MockData {
  static List<Category> categories = [
    Category(id: '1', name: 'Phones', image: 'assets/images/phones.png'),
    Category(id: '2', name: 'Laptops', image: 'assets/images/laptops.png'),
    Category(
      id: '3',
      name: 'Accessories',
      image: 'assets/images/accessories.png',
    ),
  ];

  static List<Product> products = [
    Product(
      id: '1',
      name: 'iPhone 15 Pro',
      description: 'Latest Apple smartphone',
      price: 999.99,
      image: 'assets/images/iphone.jpg',
      categoryId: '1',
    ),
    Product(
      id: '2',
      name: 'MacBook Pro 16"',
      description: 'Powerful laptop for professionals',
      price: 2499.99,
      image: 'assets/images/laptop.png',
      categoryId: '2',
    ),
    Product(
      id: '3',
      name: 'Wireless Earbuds',
      description: 'High-quality sound with Bluetooth',
      price: 199.99,
      image: 'assets/images/earbuds.png',
      categoryId: '3',
    ),
  ];
}

class HomeRepository {
  Future<List<Category>> getCategories() async {
    // later replace with API call
    await Future.delayed(const Duration(milliseconds: 500));
    return MockData.categories;
  }

  Future<List<Product>> getProducts() async {
    // later replace with API call
    await Future.delayed(const Duration(milliseconds: 500));
    return MockData.products;
  }

  Future<List<Product>> getProductsByCategory(String categoryId) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return MockData.products
        .where((product) => product.categoryId == categoryId)
        .toList();
  }
}
