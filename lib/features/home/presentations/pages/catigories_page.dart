import 'package:e_commerce/core/style/app_color.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:e_commerce/features/home/domain/entities/product.dart';

class CategoriesPage extends StatelessWidget {
  final List<dynamic> categories;
  final List<Product> products;

  const CategoriesPage({
    super.key,
    required this.categories,
    required this.products,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("See all")),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 0.8,
        ),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          return InkWell(
            onTap: () {
              context.push(
                "/category-products",
                extra: {"categoryId": category.id, "products": products},
              );
            },
            child: Column(
              children: [
                CircleAvatar(
                  radius: 50,
                  backgroundColor: AppColors.lightGrey,
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Image.network(category.iconUrl, fit: BoxFit.scaleDown),
                  ),
                ),
                 SizedBox(height: 8),
                Text(
                  category.name['en'] ?? "No name",
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
