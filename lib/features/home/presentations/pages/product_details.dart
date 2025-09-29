import 'dart:developer';
import 'package:e_commerce/core/style/app_color.dart';
import 'package:e_commerce/features/home/data/models/cart_item_model.dart';
import 'package:e_commerce/features/home/domain/entities/cart_item.dart';
import 'package:e_commerce/features/home/domain/entities/product.dart';
import 'package:e_commerce/features/home/domain/entities/review.dart';
import 'package:e_commerce/features/home/presentations/bloc/cart_bloc/cart_bloc.dart';
import 'package:e_commerce/features/home/presentations/bloc/review_bloc/review_bloc.dart';
import 'package:e_commerce/features/home/presentations/bloc/review_bloc/review_event.dart';
import 'package:e_commerce/features/home/presentations/bloc/review_bloc/review_state.dart';
import 'package:e_commerce/features/home/presentations/bloc/wishlist_bloc/wishlist_bloc.dart';
import 'package:e_commerce/features/home/presentations/bloc/wishlist_bloc/wishlist_event.dart';
import 'package:e_commerce/features/home/presentations/bloc/wishlist_bloc/wishlist_state.dart';
import 'package:e_commerce/core/di/injection_container.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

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

  @override
  void initState() {
    super.initState();
    final uid = sl<FirebaseAuth>().currentUser!.uid;
    context.read<CartBloc>().add(LoadCart(uid));
    context.read<ReviewBloc>().add(GetReviewsEvent(widget.product.id));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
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
            icon: const Icon(Icons.share, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _showAddReviewBottomSheet(context);
        },
        child: const Icon(Icons.add_comment),
      ),

      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: SafeArea(
          child: ListView(
            children: [
              // 🔹 Product Image carousel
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
              SizedBox(height: 30.h),
              // 🔹 Image indicator dots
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
                          : AppColors.productBlue,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 40.h),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  widget.product.name,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 22.sp,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              SizedBox(height: 8.h),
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
                        const Icon(Icons.star, color: Colors.white, size: 16),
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
                    "(${widget.product.averageRating} Review)",
                    style: TextStyle(
                      fontSize: 13.sp,
                      color: AppColors.productBlue,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16.h),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Color",
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 24.sp,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              SizedBox(height: 8.h),
              Row(
                children: [
                  _colorDot(Colors.pink, 0),
                  _colorDot(AppColors.productGray, 1),
                  _colorDot(AppColors.productBlue, 2),
                  _colorDot(AppColors.primary, 3),
                  _colorDot(AppColors.textPrimary, 4),
                ],
              ),
              SizedBox(height: 16.h),
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: widget.product.description,
                      style: TextStyle(
                        fontSize: 16.sp,
                        color: AppColors.productBlue,
                      ),
                    ),
                    // TextSpan(
                    //   text: "Read more",
                    //   style: TextStyle(
                    //     fontSize: 16.sp,
                    //     fontWeight: FontWeight.bold,
                    //     color: AppColors.textPrimary,
                    //   ),
                    // ),
                  ],
                ),
              ),
              BlocBuilder<ReviewBloc, ReviewState>(
                builder: (context, state) {
                  if (state is ReviewLoading) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (state is ReviewLoaded) {
                    final reviews = state.reviews;

                    if (reviews.isEmpty) {
                      return const Text("Hozircha izoh yo‘q");
                    }

                    return SizedBox(
                      height: 200, // fixed height scroll uchun
                      child: ListView.builder(
                        shrinkWrap: true,
                        itemCount: reviews.length,
                        itemBuilder: (context, index) {
                          final review = reviews[index];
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
                        },
                      ),
                    );
                  } else if (state is ReviewError) {
                    return Text("Xatolik: ${state.message}");
                  }
                  return const SizedBox.shrink();
                },
              ),

              const Spacer(),
            ],
          ),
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

          if (!inCart) {
            // Agar cart’da yo‘q bo‘lsa
            return Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
              child: Row(
                children: [
                  Text(
                    "\$${widget.product.price.toStringAsFixed(2)}",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20.sp,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const Spacer(),
                  SizedBox(
                    height: 50.h,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                      ),
                      onPressed: () {
                        final uid = sl<FirebaseAuth>().currentUser!.uid;
                        context.read<CartBloc>().add(
                          AddItem(
                            uid,
                            CartItem(
                              id: '', // firestoreda auto id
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
                      },
                      child: Text(
                        "Add to Cart",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16.sp,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          } else {
            // Agar cart’da bo‘lsa → +/− va Go to Cart
            return Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () {
                      final uid = sl<FirebaseAuth>().currentUser!.uid;
                      if (item.qty > 1) {
                        context.read<CartBloc>().add(
                          UpdateQty(uid, item.id, item.qty - 1),
                        );
                      } else {
                        context.read<CartBloc>().add(
                          RemoveItem(uid, item.id),
                        );
                      }
                    },
                    icon: const Icon(Icons.remove_circle_outline, size: 28),
                  ),
                  Text(
                    "${item.qty}",
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      final uid = sl<FirebaseAuth>().currentUser!.uid;
                      context.read<CartBloc>().add(
                        UpdateQty(uid, item.id, item.qty + 1),
                      );
                    },
                    icon: const Icon(Icons.add_circle_outline, size: 28),
                  ),
                  const Spacer(),
                  SizedBox(
                    height: 50.h,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                      ),
                      onPressed: () => context.push('/cart'),
                      child: Text(
                        "Go to Cart",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16.sp,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          }
        }
        return const SizedBox.shrink();
      },
    );
  }

  Widget _colorDot(Color color, int index) {
    final isSelected = _selectedColorIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedColorIndex = index;
        });
      },
      child: Container(
        margin: EdgeInsets.only(right: 14.w),
        width: 34.w,
        height: 34.w,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color,
          border: Border.all(
            color: isSelected ? AppColors.textLight : AppColors.cardBackground,
            width: isSelected ? 6 : 1,
          ),
        ),
      ),
    );
  }

  void _showAddReviewBottomSheet(BuildContext context) {
    final TextEditingController commentController = TextEditingController();
    int rating = 5; // default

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
              const Text(
                "Izoh qoldirish",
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
                child: const Text("Yuborish"),
              ),
              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }
}
