import 'dart:async';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:e_commerce/core/style/app_color.dart';
import 'package:e_commerce/features/home/presentations/bloc/wishlist_bloc/wishlist_bloc.dart';
import 'package:e_commerce/features/home/presentations/bloc/wishlist_bloc/wishlist_event.dart';
import 'package:e_commerce/features/home/presentations/bloc/wishlist_bloc/wishlist_state.dart';
import 'package:e_commerce/core/di/injection_container.dart';
import 'package:e_commerce/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../domain/entities/product.dart';
import '../bloc/home_bloc/home_bloc.dart';
import '../bloc/home_bloc/home_event.dart';
import '../bloc/home_bloc/home_state.dart';
import 'search.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();

    // Home ma’lumotlarni yuklash
    context.read<HomeBloc>().add(LoadHomeData());

    // Wishlistni yuklash
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid != null) {
      context.read<WishlistBloc>().add(LoadWishlist(uid));
    }
  }

  @override
  Widget build(BuildContext context) {
    final currentLocale = context.locale; // localization o`zgarmi qosa shuni ishlatilsin
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return BlocBuilder<HomeBloc, HomeState>(
      builder: (context, state) {
        if (state is HomeLoading) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        } else if (state is HomeError) {
          return Scaffold(body: Center(child: Text("${LocaleKeys.error.tr()} ${state.message}")));
        } else if (state is HomeLoaded) {
          return Scaffold(
            body: SafeArea(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 🔍 Search bar
                    Padding(
                      padding: EdgeInsets.all(16.w),
                      child: Row(
                        children: [
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                context.push(
                                  "/search",
                                  extra: state.products,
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
                                child: Row(
                                  children: [
                                    Icon(Icons.search, color: Colors.grey),
                                    SizedBox(width: 8),
                                    Text(LocaleKeys.search_products.tr()),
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

                    if (state.banners.isNotEmpty)
                      CarouselSlider(
                        options: CarouselOptions(
                          height: 200.h,
                          autoPlay: true,
                          enlargeCenterPage: true,
                        ),
                        items: state.banners.map((banner) {
                          return ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.network(
                              banner.imageUrl,
                              fit: BoxFit.cover,
                              width: double.infinity,
                            ),
                          );
                        }).toList(),
                      ),

                    SizedBox(height: 22.h),

                    Row(
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                          child: Text(
                            LocaleKeys.categories.tr(),
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 24.sp,
                            ),
                          ),
                        ),
                        Spacer(),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                          child: TextButton(
                            onPressed: () {
                              context.push(
                                "/categories",
                                extra: {
                                  "categories": state.categories,
                                  "products": state.products,
                                },
                              );
                            },
                            child: Text(
                              // LocaleKeys.see_all.tr(),
                              LocaleKeys.see_all.tr(),
                              style: TextStyle(
                                color: isDark
                                    ? AppColors.darkTextSecondary
                                    : AppColors.darkBackground,
                                fontSize: 20,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 10.h),

                    SizedBox(
                      height: 120.h,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: state.categories.length,
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        itemBuilder: (context, index) {
                          final category = state.categories[index];
                          return InkWell(
                            onTap: () {
                              context.push(
                                "/category-products",
                                extra: {
                                  "categoryId": category.id,
                                  "products": state.products,
                                },
                              );
                            },
                            child: Container(
                              width: 80.w,
                              margin: EdgeInsets.only(right: 12.w),
                              child: Column(
                                children: [
                                  CircleAvatar(
                                    radius: 35,
                                    backgroundColor: AppColors.lightGrey,
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Image.network(
                                        category.iconUrl,
                                        fit: BoxFit.contain,
                                      ),
                                    ),
                                  ),

                                  SizedBox(height: 6.h),
                                  Text(
                                    category.name['en'] ?? 'No name',
                                    style: TextStyle(
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    textAlign: TextAlign.center,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),

                    SizedBox(height: 20.h),
                    Row(
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                          child: Text(
                            LocaleKeys.products.tr(),
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 24.sp,
                            ),
                          ),
                        ),
                        Spacer(),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                          child: TextButton(
                            onPressed: () {
                              context.push(
                                "/all-products",
                                extra: state.products,
                              );
                            },
                            child: Text(
                              LocaleKeys.see_all.tr(),
                              style: TextStyle(
                                color: isDark
                                    ? AppColors.darkTextSecondary
                                    : AppColors.darkBackground,
                                fontSize: 20,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 10.h),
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
    );
  }
}

class ProductCard extends StatefulWidget {
  final Product product;
  const ProductCard({super.key, required this.product});

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  late final PageController _pageController;
  int _currentPage = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();

    // if (widget.product.images.isNotEmpty) {
    //   _timer = Timer.periodic(const Duration(seconds: 3), (timer) {
    //     if (_currentPage < widget.product.images.length - 1) {
    //       _currentPage++;
    //     } else {
    //       _currentPage = 0;
    //     }
    //
    //     if (_pageController.hasClients) {
    //       _pageController.animateToPage(
    //         _currentPage,
    //         duration: const Duration(milliseconds: 400),
    //         curve: Curves.easeInOut,
    //       );
    //     }
    //   });
    // }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final product = widget.product;

    return Container(
      margin: const EdgeInsets.all(8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              // 📸 Product image carousel
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: SizedBox(
                  height: 180,
                  child: PageView.builder(
                    controller: _pageController,
                    itemCount: product.images.length,
                    itemBuilder: (context, index) {
                      return Image.network(
                        product.images[index],
                        fit: BoxFit.cover,
                      );
                    },
                  ),
                ),
              ),

              // ❤️ Wishlist button
              Positioned(
                right: 8,
                top: 8,
                child: BlocBuilder<WishlistBloc, WishlistState>(
                  builder: (context, state) {
                    final isLiked = state.wishlistIds.contains(product.id);

                    return GestureDetector(
                      onTap: () {
                        context.read<WishlistBloc>().add(
                          ToggleWishlistEvent(
                            sl<FirebaseAuth>()
                                .currentUser!
                                .uid, // 🔑 bu joyda FirebaseAuth.instance.currentUser!.uid qo‘y
                            product.id,
                            isLiked,
                          ),
                        );
                      },
                      child: CircleAvatar(
                        backgroundColor: Colors.white,
                        child: Icon(
                          isLiked ? Icons.favorite : Icons.favorite_border,
                          color: isLiked ? Colors.red : Colors.grey,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            product.name,
            style: const TextStyle(fontWeight: FontWeight.bold),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            "\$${product.price.toStringAsFixed(2)}",
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.green,
            ),
          ),
        ],
      ),
    );
  }
}
