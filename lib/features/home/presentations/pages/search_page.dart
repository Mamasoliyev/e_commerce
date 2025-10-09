import 'dart:math';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:e_commerce/core/style/app_color.dart';
import 'package:e_commerce/features/home/presentations/bloc/home_bloc/home_bloc.dart';
import 'package:e_commerce/features/home/presentations/bloc/home_bloc/home_state.dart';
import 'package:e_commerce/features/home/presentations/pages/brand_product_page.dart';
import 'package:e_commerce/features/home/presentations/pages/home_page.dart';
import 'package:e_commerce/features/home/presentations/pages/search.dart';
import 'package:e_commerce/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../domain/entities/product.dart';

class SearchPage extends StatefulWidget {
  final List<Product> products;
  const SearchPage({super.key, required this.products});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  List<Product> randomProducts = [];
  List<Map<String, String>> brands = [];

  @override
  void initState() {
    super.initState();
    final random = Random();
    final shuffled = List<Product>.from(widget.products)..shuffle(random);
    randomProducts = shuffled.take(5).toList();

    final brandMap = <String, String>{};
    for (var p in widget.products) {
      if (p.brand.isNotEmpty && p.brandUrl.isNotEmpty) {
        brandMap[p.brand] = p.brandUrl;
      }
    }
    brands = brandMap.entries
        .map((e) => {"name": e.key, "url": e.value})
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () {
        FocusScope.of(context).unfocus();
        context.go('/home');
      },
      child: BlocBuilder<HomeBloc, HomeState>(
        builder: (context, state) {
          if (state is HomeLoading) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          } else if (state is HomeError) {
            return Scaffold(
              body: Center(child: Text("Error: ${state.message}")),
            );
          } else if (state is HomeLoaded) {
            return Scaffold(
              body: SafeArea(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.all(16.w),
                        child: Row(
                          children: [
                            Expanded(
                              child: GestureDetector(
                                onTap: () {
                                  showSearch(
                                    context: context,
                                    delegate: Search(state.products),
                                  );
                                },
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 12.w,
                                    vertical: 10.h,
                                  ),
                                  decoration: BoxDecoration(
                                    border: Border.all(color: Colors.grey),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: const Row(
                                    children: [
                                      Icon(Icons.search, color: Colors.grey),
                                      SizedBox(width: 8),
                                      Text("Search products..."),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: 10.w),
                            IconButton.outlined(
                              onPressed: () {},
                              icon: Icon(Icons.filter_list),
                            ),
                          ],
                        ),
                      ),
                      if (randomProducts.isNotEmpty)
                        CarouselSlider(
                          options: CarouselOptions(
                            height: 180.h,
                            autoPlay: true,
                            enlargeCenterPage: true,
                            viewportFraction: 0.9,
                          ),
                          items: randomProducts.map((p) {
                            return GestureDetector(
                              onTap: () {
                                context.push("/product-detail", extra: p);
                              },
                              child: Container(
                                margin: const EdgeInsets.symmetric(
                                  horizontal: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(16),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black12,
                                      blurRadius: 6,
                                      offset: const Offset(0, 3),
                                    ),
                                  ],
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(12),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Text(
                                              p.name,
                                              style: TextStyle(
                                                color: AppColors.textPrimary,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 20.sp,
                                              ),
                                              maxLines: 2,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                            SizedBox(height: 6.h),
                                            Text(
                                              p.brand,
                                              style: TextStyle(
                                                fontSize: 13.sp,
                                                color: Colors.grey.shade600,
                                              ),
                                            ),
                                            SizedBox(height: 8.h),
                                            Text(
                                              "\$${p.price.toStringAsFixed(2)}",
                                              style: TextStyle(
                                                color: Colors.green,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 15.sp,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(width: 8.w),
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(12),
                                        child: Image.network(
                                          p.images.isNotEmpty
                                              ? p.images.first
                                              : '',
                                          width: 100.w,
                                          height: 100.h,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      SizedBox(height: 20.h),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        child: Text(
                          LocaleKeys.brands.tr(),
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 20.sp,
                          ),
                        ),
                      ),
                      SizedBox(height: 10.h),
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        itemCount: brands.length > 3 ? 4 : brands.length,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              mainAxisSpacing: 12,
                              crossAxisSpacing: 12,
                              childAspectRatio: 1.6,
                            ),
                        itemBuilder: (context, index) {
                          if (index == 3 && brands.length > 3) {
                            return GestureDetector(
                              onTap: () {
                                showModalBottomSheet(
                                  backgroundColor: isDark
                                      ? AppColors.darkBorder
                                      : AppColors.background,
                                  context: context,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.vertical(
                                      top: Radius.circular(10),
                                    ),
                                  ),
                                  builder: (_) {
                                    return Padding(
                                      padding: const EdgeInsets.all(16),
                                      child: GridView.builder(
                                        shrinkWrap: true,
                                        physics:
                                            const NeverScrollableScrollPhysics(),
                                        itemCount: brands.length,
                                        gridDelegate:
                                            const SliverGridDelegateWithFixedCrossAxisCount(
                                              crossAxisCount: 3,
                                              mainAxisSpacing: 12,
                                              crossAxisSpacing: 12,
                                              childAspectRatio: 1.6,
                                            ),
                                        itemBuilder: (context, i) {
                                          final brand = brands[i];
                                          return GestureDetector(
                                            onTap: () {
                                              Navigator.pop(context);
                                              final filteredProducts = widget
                                                  .products
                                                  .where(
                                                    (p) =>
                                                        p.brand ==
                                                        brand["name"],
                                                  )
                                                  .toList();
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (_) =>
                                                      BrandProductsPage(
                                                        brandName:
                                                            brand["name"]!,
                                                        products:
                                                            filteredProducts,
                                                      ),
                                                ),
                                              );
                                            },
                                            child: Container(
                                              decoration: BoxDecoration(
                                                color: Colors.white,
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                                border: Border.all(
                                                  color: Colors.grey.shade300,
                                                ),
                                              ),
                                              child: Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  Expanded(
                                                    child: Padding(
                                                      padding:
                                                          const EdgeInsets.all(
                                                            5,
                                                          ),
                                                      child: Image.network(
                                                        brand["url"]!,
                                                        fit: BoxFit.contain,
                                                      ),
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
                                );
                              },
                              child: Card(
                                color: AppColors.background,
                                child: Center(
                                  child: Text(
                                    LocaleKeys.more.tr(),
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 17.sp,
                                      color: AppColors.darkBackground,
                                    ),
                                  ),
                                ),
                              ),
                            );
                          }

                          final brand = brands[index];
                          return GestureDetector(
                            onTap: () {
                              final filteredProducts = widget.products
                                  .where((p) => p.brand == brand["name"])
                                  .toList();
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => BrandProductsPage(
                                    brandName: brand["name"]!,
                                    products: filteredProducts,
                                  ),
                                ),
                              );
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: Colors.grey.shade300),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Expanded(
                                    child: Padding(
                                      padding: const EdgeInsets.all(12),
                                      child: Image.network(
                                        brand["url"]!,
                                        fit: BoxFit.contain,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                      SizedBox(height: 20.h),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        child: Text(
                          LocaleKeys.products.tr(),
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 20.sp,
                          ),
                        ),
                      ),
                      GridView.builder(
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
                    ],
                  ),
                ),
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
