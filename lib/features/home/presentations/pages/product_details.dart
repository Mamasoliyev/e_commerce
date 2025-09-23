import 'package:flutter/material.dart';

class ProductDetails extends StatefulWidget {
  final dynamic product;
  const ProductDetails({super.key,required this.product});

  @override
  State<ProductDetails> createState() => _ProductDetailsState();
}

class _ProductDetailsState extends State<ProductDetails> {
  @override
  Widget build(BuildContext context) {
    return Scaffold();
  }
}
