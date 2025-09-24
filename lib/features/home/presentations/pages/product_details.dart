import 'package:e_commerce/features/home/domain/entities/cart_itom.dart';
import 'package:e_commerce/features/home/domain/entities/product.dart';
import 'package:e_commerce/features/home/presentations/bloc/cart_block.dart';
import 'package:e_commerce/features/home/presentations/bloc/cart_event.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductDetails extends StatefulWidget {
  final Product product;
  const ProductDetails({super.key, required this.product});

  @override
  State<ProductDetails> createState() => _ProductDetailsState();
}

class _ProductDetailsState extends State<ProductDetails> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.product.name)),
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              widget.product.images[0],
              fit: BoxFit.cover,
              height: 300.h,
              width: double.infinity,
            ),
            SizedBox(height: 20.h),
            Text(
              widget.product.name,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24.sp),
            ),
            Text(
              "\$${widget.product.price.toStringAsFixed(2)}",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.green,
                fontSize: 20.sp,
              ),
            ),
            SizedBox(height: 20.h),
            ElevatedButton(
              onPressed: () {
                context.read<CartBloc>().add(
                  AddToCart(
                    CartItem(
                      id: widget.product.id.toString(),
                      name: widget.product.name,
                      imageUrl: widget.product.images[0],
                      price: widget.product.price,
                      quantity: 1,
                    ),
                  ),
                );
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("${widget.product.name} added to cart")),
                );
              },
              child: const Text("Add to Cart"),
            ),
          ],
        ),
      ),
    );
  }
}
