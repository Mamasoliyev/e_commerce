import 'package:e_commerce/core/style/app_color.dart';
import 'package:e_commerce/features/home/domain/entities/product.dart';
import 'package:e_commerce/features/home/presentations/bloc/wishlist_bloc/wishlist_bloc.dart';
import 'package:e_commerce/features/home/presentations/bloc/wishlist_bloc/wishlist_event.dart';
import 'package:e_commerce/features/home/presentations/bloc/wishlist_bloc/wishlist_state.dart';
import 'package:e_commerce/injection_container.dart';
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
              final productId =
                  widget.product.id; // ✅ widget.product dan olamiz
              final isLiked = state.wishlistIds.contains(productId);

              return IconButton(
                icon: Icon(
                  isLiked ? Icons.favorite : Icons.favorite_border,
                  color: isLiked ? Colors.red : Colors.black,
                ),
                onPressed: () {
                  // ⚠️ uid ni bu yerda olishing kerak
                  final uid = sl<FirebaseAuth>().currentUser!.uid;
                  // yoki: FirebaseAuth.instance.currentUser!.uid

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
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: SafeArea(
          child: Column(
            children: [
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
              SizedBox(
                height: 8.h,
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "\$${widget.product.price.toStringAsFixed(2)}",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 20.sp,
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
                    "(240 Review)",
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
                      text:
                          "Experience immersive sound with deep bass and crisp clarity in a sleek, modern design. Enjoy up to 40 hours of battery life, smooth Bluetooth connection, and all-day comfort. ",
                      style: TextStyle(
                        fontSize: 16.sp,
                        color: AppColors.productBlue,
                      ),
                    ),
                    TextSpan(
                      text: "Read more",
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                height: 50.h,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                  ),
                  onPressed: () {
                    context.push('/card', extra: widget.product);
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
        ),
      ),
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
}
