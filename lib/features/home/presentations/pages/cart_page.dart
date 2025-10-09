import 'package:e_commerce/core/style/app_color.dart';
import 'package:e_commerce/features/home/presentations/bloc/cart_bloc/cart_bloc.dart';
import 'package:e_commerce/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/cart_item.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  final String uid = FirebaseAuth.instance.currentUser!.uid;

  @override
  void initState() {
    super.initState();
    context.read<CartBloc>().add(LoadCart(uid));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(LocaleKeys.cart_title.tr()),
        backgroundColor: AppColors.textLight,
        elevation: 1,
      ),
      body: Column(
        children: [
          Expanded(
            child: BlocConsumer<CartBloc, CartState>(
              buildWhen: (previous, current) {
                // Rebuild for loaded, error, or initial loading (not after CartLoaded)
                return current is CartLoaded ||
                    current is CartError ||
                    (current is CartLoading && previous is! CartLoaded);
              },
              listener: (context, state) {
                if (state is CartError) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("${LocaleKeys.error.tr()} ${state.message}")),
                  );
                  // Reload cart to revert optimistic updates
                  context.read<CartBloc>().add(LoadCart(uid));
                }
              },
              builder: (context, state) {
                if (state is CartLoading && context is! CartLoaded) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is CartLoaded) {
                  if (state.items.isEmpty) {
                    return Center(child: Text(LocaleKeys.cart_empty.tr()));
                  }
                  return ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: state.items.length,
                    itemBuilder: (context, index) {
                      final item = state.items[index];
                      return CartItemCard(uid: uid, item: item);
                    },
                  );
                } else if (state is CartError) {
                  return Center(child: Text("${LocaleKeys.error.tr()} ${state.message}"));
                }
                return const SizedBox.shrink();
              },
            ),
          ),
          BlocSelector<CartBloc, CartState, double>(
            selector: (state) {
              if (state is CartLoaded) {
                return state.items.fold(
                  0.0,
                      (sum, item) => sum + (item.price * item.qty),
                );
              }
              return 0.0;
            },
            builder: (context, total) {
              return CartSummary(total: total);
            },
          ),
        ],
      ),
    );
  }
}

class CartItemCard extends StatelessWidget {
  final String uid;
  final CartItem item;

  const CartItemCard({super.key, required this.uid, required this.item});

  @override
  Widget build(BuildContext context) {
    final currentLocale = context.locale; // localization o`zgarmi qosa shuni ishlatilsin
    return Card(
      color: Colors.white,
      elevation: 4,
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.network(
              item.imageUrl,
              width: 70,
              height: 70,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => const Icon(Icons.error),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "\$${item.price.toStringAsFixed(2)}",
                    style: const TextStyle(
                      color: Colors.grey,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                IconButton(
                  icon: const Icon(
                    Icons.delete,
                    color: AppColors.darkTextSecondary,
                  ),
                  onPressed: () {
                    context.read<CartBloc>().add(RemoveItem(uid, item.id));
                  },
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.remove),
                      onPressed: () {
                        context
                            .read<CartBloc>()
                            .add(UpdateQty(uid, item.id, item.qty - 1));
                      },
                    ),
                    Text("${item.qty}"),
                    IconButton(
                      icon: const Icon(Icons.add),
                      onPressed: () {
                        context
                            .read<CartBloc>()
                            .add(UpdateQty(uid, item.id, item.qty + 1));
                      },
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class CartSummary extends StatelessWidget {
  final double total;

  const CartSummary({super.key, required this.total});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(color: Colors.grey.shade300),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                LocaleKeys.total.tr(),
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                "\$${total.toStringAsFixed(2)}",
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: () {
              showDialog(
                context: context,
                builder: (_) => AlertDialog(
                  title: Text(LocaleKeys.checkout.tr()),
                  content: Text(LocaleKeys.checkout_confirmed.tr()),
                  actions: [
                    TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                        // Optionally trigger checkout event
                        // context.read<CartBloc>().add(ClearCartEvent(uid));
                      },
                      child: Text(LocaleKeys.ok.tr()),
                    ),
                  ],
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              minimumSize: const Size(double.infinity, 50),
              backgroundColor: AppColors.primary,
            ),
            child: Text(
              LocaleKeys.checkout.tr(),
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}