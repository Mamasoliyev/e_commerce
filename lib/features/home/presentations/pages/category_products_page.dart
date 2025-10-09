import 'package:e_commerce/features/home/presentations/bloc/home_bloc/home_bloc.dart';
import 'package:e_commerce/features/home/presentations/bloc/home_bloc/home_state.dart';
import 'package:e_commerce/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:e_commerce/features/home/domain/entities/product.dart';
import 'package:e_commerce/features/home/presentations/pages/home_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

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

    return BlocBuilder<HomeBloc, HomeState>(
      builder: (context, state) {
        if (state is HomeLoading) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        } else if (state is HomeError) {
          return Scaffold(
            body: Center(child: Text("${LocaleKeys.error.tr()} ${state.message}")),
          );
        } else if (state is HomeLoaded) {
          return Scaffold(
            appBar: AppBar(title: Text(LocaleKeys.products.tr())),
            body: filtered.isEmpty
                ? Center(child: Text("No products found"))
                : GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 10,
                          crossAxisSpacing: 10,
                          childAspectRatio: 0.69,
                        ),
                    itemCount: state.products.length,
                    itemBuilder: (context, index) {
                      return InkWell(
                        onTap: () {
                          final product = state.products[index];
                          context.push("/product-detail", extra: product);
                        },
                        child: ProductCard(product: state.products[index]),
                      );
                    },
                  ),
          );
        }
        // Fallback widget if none of the above states match
        return const Scaffold(
          body: Center(child: Text("Unknown state")),
        );
      },
    );
  }
}
