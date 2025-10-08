import 'package:e_commerce/core/style/app_color.dart';
import 'package:e_commerce/features/home/domain/entities/product.dart';
import 'package:e_commerce/features/home/presentations/pages/home_page.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class BrandProductsPage extends StatelessWidget {
  final String brandName;
  final List<Product> products;

  const BrandProductsPage({
    super.key,
    required this.brandName,
    required this.products,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(brandName),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: products.isEmpty
          ? const Center(
              child: Text("No products available for this brand"),
            )
          : GridView.builder(
              padding: const EdgeInsets.all(12),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.69,
              ),
              itemCount: products.length,
              itemBuilder: (context, index) {
                final product = products[index];
                return InkWell(
                  onTap: () {
                    context.push("/product-detail", extra: product);
                  },
                  child: ProductCard(product: product),
                );
              },
            ),
    );
  }
}
