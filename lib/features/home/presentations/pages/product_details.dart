import 'dart:developer';
import 'package:e_commerce/core/style/app_color.dart';
import 'package:e_commerce/features/home/data/models/cart_item_model.dart';
import 'package:e_commerce/features/home/domain/entities/cart_item.dart';
import 'package:e_commerce/features/home/domain/entities/product.dart';
import 'package:e_commerce/features/home/domain/entities/review.dart';
import 'package:e_commerce/features/home/domain/repositories/home_repository.dart';
import 'package:e_commerce/features/home/presentations/bloc/cart_bloc/cart_bloc.dart';
import 'package:e_commerce/features/home/presentations/bloc/review_bloc/review_bloc.dart';
import 'package:e_commerce/features/home/presentations/bloc/review_bloc/review_event.dart';
import 'package:e_commerce/features/home/presentations/bloc/review_bloc/review_state.dart';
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
import 'package:share_plus/share_plus.dart';

class ProductDetails extends StatefulWidget {
  final Product product;

  const ProductDetails({super.key, required this.product});

  @override
  State<ProductDetails> createState() => _ProductDetailsState();
}

class _ProductDetailsState extends State<ProductDetails> {
  int _currentPage = 0;
  final PageController _pageController = PageController();
  int _selectedColorIndex = 0;
  String? _uid;

  final List<Color> _colors = [
    AppColors.pink,
    AppColors.productGray,
    AppColors.darkBorder,
    AppColors.productBlue,
    AppColors.textPrimary,
  ];

  @override
  void initState() {
    super.initState();
    final uid = sl<FirebaseAuth>().currentUser!.uid;
    context.read<CartBloc>().add(LoadCart(uid));
    _initializeUid();
    context.read<ReviewBloc>().add(GetReviewsEvent(widget.product.id));
  }

  Future<void> _initializeUid() async {
    final user = sl<FirebaseAuth>().currentUser;
    if (user != null) {
      setState(() {
        _uid = user.uid;
      });
      context.read<CartBloc>().add(LoadCart(_uid!));
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Please log in to use the cart")));
    }
  }

  @override
  Widget build(BuildContext context) {
    final currentLocale = context.locale; // localization o`zgarmi qosa shuni ishlatilsin
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          BlocBuilder<WishlistBloc, WishlistState>(
            builder: (context, state) {
              final productId = widget.product.id;
              final isLiked = state.wishlistIds.contains(productId);
              return IconButton(
                icon: Icon(
                  isLiked ? Icons.favorite : Icons.favorite_border,
                  color: isLiked ? Colors.red : Colors.black,
                ),
                onPressed: () {
                  final uid = sl<FirebaseAuth>().currentUser!.uid;
                  context.read<WishlistBloc>().add(
                    ToggleWishlistEvent(uid, productId, isLiked),
                  );
                },
              );
            },
          ),

          IconButton(
            icon: const Icon(Icons.share),
            onPressed: () async {
              final productId = widget.product.id;
              final url = "https://e-commerce-bfa1b.web.app/product/$productId";

              final params = ShareParams(
                text: 'Bu mahsulotni ko‘r: $url',
              );

              final result = await SharePlus.instance.share(params);

              if (result.status == ShareResultStatus.success) {
                debugPrint('Foydalanuvchi mahsulotni ulashdi!');
              } else if (result.status == ShareResultStatus.dismissed) {
                debugPrint('Ulash bekor qilindi.');
              }
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _showAddReviewBottomSheet(context);
        },
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.textLight,
        child: const Icon(
          Icons.comment,
          size: 33,
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(16.w),
          children: [
            /// 🔹 Product Image carousel
            SizedBox(
              height: 250.h,
              child: PageView.builder(
                controller: _pageController,
                itemCount: widget.product.images.length,
                onPageChanged: (index) {
                  setState(() => _currentPage = index);
                },
                itemBuilder: (context, index) {
                  return Image.network(
                    widget.product.images[index],
                    fit: BoxFit.contain,
                  );
                },
              ),
            ),
            SizedBox(height: 20.h),

            /// 🔹 Indicator dots
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                widget.product.images.length,
                (index) => Container(
                  margin: EdgeInsets.symmetric(horizontal: 4.w),
                  width: 8.w,
                  height: 8.w,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: _currentPage == index
                        ? AppColors.textPrimary
                        : AppColors.productGray,
                  ),
                ),
              ),
            ),
            SizedBox(height: 20.h),

            /// 🔹 Name
            Text(
              widget.product.name,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 22.sp,
              ),
            ),
            SizedBox(height: 8.h),

            /// 🔹 Rating
            Row(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 6.w,
                    vertical: 2.h,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(4.r),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.star,
                        color: Colors.white,
                        size: 16,
                      ),
                      SizedBox(width: 4.w),
                      Text(
                        "4.9",
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 6.w),
                Text(
                  "(${widget.product.averageRating} ${LocaleKeys.reviews.tr()})",
                  style: TextStyle(
                    fontSize: 13.sp,
                    color: AppColors.productBlue,
                  ),
                ),
              ],
            ),
            SizedBox(height: 16.h),

            Text(
              "\$${widget.product.price.toStringAsFixed(2)}",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20.sp,
              ),
            ),
            SizedBox(height: 16.h),

            /// 🔹 Color options
            Text(
              LocaleKeys.color.tr(),
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 20.sp,
              ),
            ),
            SizedBox(height: 16.h),

            /// 🔹 Rang tugmalari Firebase ro‘yxatiga bog‘langan
            Row(
              children: List.generate(
                widget.product.images.length,
                (index) => _colorDot(
                  _colors[index % _colors.length],
                  index,
                ),
              ),
            ),
            SizedBox(height: 16.h),

            /// 🔹 Description
            Text(
              widget.product.description,
              style: TextStyle(
                fontSize: 16.sp,
                color: AppColors.productBlue,
              ),
            ),
            SizedBox(height: 16.h),

            /// 🔹 Reviews
            BlocBuilder<ReviewBloc, ReviewState>(
              builder: (context, state) {
                if (state is ReviewLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is ReviewLoaded) {
                  final reviews = state.reviews;
                  if (reviews.isEmpty) {
                    return Text(LocaleKeys.no_reviews.tr());
                  }
                  return Column(
                    children: reviews.map((review) {
                      return ListTile(
                        leading: const Icon(Icons.person),
                        title: Text(review.userName ?? 'No name'),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: List.generate(
                                5,
                                (starIndex) => Icon(
                                  starIndex < review.rating
                                      ? Icons.star
                                      : Icons.star_border,
                                  size: 16,
                                  color: Colors.amber,
                                ),
                              ),
                            ),
                            Text(review.comment),
                          ],
                        ),
                        trailing: Text(
                          "${review.createdAt.day}/${review.createdAt.month}/${review.createdAt.year}",
                          style: const TextStyle(fontSize: 12),
                        ),
                      );
                    }).toList(),
                  );
                } else if (state is ReviewError) {
                  return Text("LocaleKeys.error.tr() ${state.message}");
                }
                return const SizedBox.shrink();
              },
            ),
          ],
        ),
      ),

      bottomNavigationBar: _buildBottomBar(context),
    );
  }

  /// 🔹 Bottom bar (Cart handling)
  Widget _buildBottomBar(BuildContext context) {
    return BlocBuilder<CartBloc, CartState>(
      builder: (context, state) {
        if (state is CartLoaded) {
          final cartItems = state.items;
          final item = cartItems.firstWhere(
            (e) => e.productId == widget.product.id,
            orElse: () => CartItemModel.empty(),
          );

          final inCart = item.productId.isNotEmpty;

          return Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: inCart ? Colors.grey : AppColors.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                  ),
                  onPressed: (!inCart && _uid != null)
                      ? () {
                          final uid = sl<FirebaseAuth>().currentUser!.uid;
                          context.read<CartBloc>().add(
                            AddItem(
                              uid,
                              CartItem(
                                id: '',
                                productId: widget.product.id,
                                name: widget.product.name,
                                imageUrl: widget.product.images[0],
                                price: widget.product.price,
                                qty: 1,
                                addedAt: DateTime.now(),
                              ),
                            ),
                          );
                          log("Mahsulot qo'shildi");
                        }
                      : null,
                  child: Text(
                    inCart ? LocaleKeys.added.tr() : LocaleKeys.add_to_cart.tr(),
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16.sp,
                      color: AppColors.textLight,
                    ),
                  ),
                ),
              ],
            ),
          );
        }
        return const SizedBox.shrink();
      },
    );
  }

  /// 🔹 Rang tanlash tugmasi
  Widget _colorDot(Color color, int index) {
    final isSelected = _selectedColorIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedColorIndex = index;
          _pageController.jumpToPage(index);
        });
      },
      child: Container(
        margin: EdgeInsets.only(right: 14.w),
        width: 34.w,
        height: 34.w,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color,
          border: isSelected
              ? Border.all(
                  color: AppColors.textLight,
                  width: 3,
                )
              : null,
        ),
      ),
    );
  }

  /// 🔹 Review qo‘shish BottomSheet
  void _showAddReviewBottomSheet(BuildContext context) {
    final TextEditingController commentController = TextEditingController();
    int rating = 5;
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
            left: 16,
            right: 16,
            top: 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                LocaleKeys.leave_review.tr(),
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  5,
                  (index) => IconButton(
                    icon: Icon(
                      index < rating ? Icons.star : Icons.star_border,
                      color: Colors.amber,
                    ),
                    onPressed: () {
                      rating = index + 1;
                      setState(() {});
                    },
                  ),
                ),
              ),
              TextField(
                controller: commentController,
                decoration: const InputDecoration(
                  hintText: "Fikringizni yozing...",
                  border: OutlineInputBorder(),
                ),
                maxLines: 3,
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: () {
                  final uid = sl<FirebaseAuth>().currentUser!.uid;
                  final userName =
                      sl<FirebaseAuth>().currentUser!.email ?? "Anonim";
                  final review = Review(
                    id: DateTime.now().millisecondsSinceEpoch.toString(),
                    userId: uid,
                    userName: userName,
                    comment: commentController.text,
                    rating: rating,
                    createdAt: DateTime.now(),
                  );
                  context.read<ReviewBloc>().add(
                    AddReviewEvent(
                      productId: widget.product.id,
                      review: review,
                    ),
                  );
                  Navigator.pop(context);
                },
                child: Text(LocaleKeys.send.tr()),
              ),
              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }
}

class ProductDetailsLoader extends StatelessWidget {
  final String productId;

  const ProductDetailsLoader({super.key, required this.productId});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Product?>(
      future: sl<HomeRepository>().getProductById(productId),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        } else if (snapshot.hasError) {
          return Scaffold(
            body: Center(child: Text("${LocaleKeys.error.tr()}: ${snapshot.error}")),
          );
        } else if (!snapshot.hasData || snapshot.data == null) {
          return const Scaffold(
            body: Center(child: Text(LocaleKeys.product_not_found)),
          );
        }

        return ProductDetails(product: snapshot.data!);
      },
    );
  }
}

