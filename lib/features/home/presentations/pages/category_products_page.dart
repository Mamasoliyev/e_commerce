import 'package:flutter/material.dart';
import 'package:e_commerce/features/home/domain/entities/product.dart';
import 'package:e_commerce/features/home/presentations/pages/home_page.dart';

class CategoryProductsPage extends StatelessWidget {
  final String categoryId;
  final List<Product> products;

  const CategoryProductsPage({
    super.key,
    required this.categoryId,
    required this.products,
  });

  @override
  Widget build(BuildContext context) {
    final filtered = products.where((p) => p.categoryId == categoryId).toList();

    return Scaffold(
      appBar: AppBar(title: const Text("Products")),
      body: filtered.isEmpty
          ? const Center(child: Text("No products found"))
          : GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 0.7,
              ),
              itemCount: filtered.length,
              itemBuilder: (context, index) {
                final product = filtered[index];
                return ProductCard(product: product);
              },
            ),
    );
  }
}
