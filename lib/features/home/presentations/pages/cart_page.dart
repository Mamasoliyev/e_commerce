import 'package:e_commerce/features/home/domain/entities/product.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CartPage extends StatefulWidget {
  final Product? initialProduct;
  final int initialQuantity;

  const CartPage({super.key, this.initialProduct, this.initialQuantity = 1});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  final Map<Product, int> _cartItems = {};

  @override
  void initState() {
    super.initState();
    if (widget.initialProduct != null) {
      _cartItems[widget.initialProduct!] = widget.initialQuantity;
    }
  }

  void _addItem(Product product) {
    setState(() {
      _cartItems[product] = (_cartItems[product] ?? 0) + 1;
    });
  }

  void _removeItem(Product product) {
    setState(() {
      if (_cartItems[product]! > 1) {
        _cartItems[product] = _cartItems[product]! - 1;
      } else {
        _cartItems.remove(product);
      }
    });
  }

  void _deleteItem(Product product) {
    setState(() {
      _cartItems.remove(product);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _cartItems.isEmpty
          ? const Center(child: Text("your cart is empty"))
          : ListView.builder(
              itemCount: _cartItems.length,
              itemBuilder: (context, index) {
                final product = _cartItems.keys.elementAt(index);
                final quantity = _cartItems[product]!;
                return Card(
                  margin: EdgeInsets.only(bottom: 10.h),
                  child: ListTile(
                    leading: Image.network(product.images[0]),
                    title: Text(product.name),
                    subtitle: Text(
                      "\$${product.price.toStringAsFixed(2)} x $quantity",
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          onPressed: () => _removeItem(product),
                          icon: Icon(Icons.remove),
                        ),
                        Text("$quantity"),
                        IconButton(
                          onPressed: () => _addItem(product),
                          icon: Icon(Icons.add),
                        ),
                        IconButton(
                          onPressed: () => _deleteItem(product),
                          icon: Icon(Icons.delete),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
