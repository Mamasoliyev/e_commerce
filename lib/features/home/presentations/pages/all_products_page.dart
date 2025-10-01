import 'package:flutter/material.dart';
import 'package:e_commerce/features/home/domain/entities/product.dart';
import 'package:e_commerce/features/home/presentations/pages/home_page.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart'; // ProductCard shu yerda

class AllProductsPage extends StatelessWidget {
  final List<Product> products;

  const AllProductsPage({super.key, required this.products});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("All Products")),
      body: GridView.builder(
        padding: EdgeInsets.symmetric(horizontal: 14.h, vertical: 10.w),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 0.70,
        ),
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          return ProductCard(product: product);
        },
      ),
    );
  }
}
