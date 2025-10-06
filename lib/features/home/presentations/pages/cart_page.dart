import 'package:e_commerce/core/style/app_color.dart';
import 'package:e_commerce/features/home/presentations/bloc/cart_bloc/cart_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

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
    // Cartni bir marta yuklaymiz
    context.read<CartBloc>().add(LoadCart(uid));
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CartBloc, CartState>(
      builder: (context, state) {
        if (state is CartLoading || state is CartInitial) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        } else if (state is CartLoaded) {
          final items = state.items;

          // jami summani to'g'ri hisoblash
          final double total = items.fold<double>(
            0.0,
            (sum, item) => sum + (item.price * item.qty),
          );

          return Scaffold(
            appBar: AppBar(
              title: const Text("Savat"),
              backgroundColor: AppColors.textLight,
              elevation: 1,
            ),
            body: items.isEmpty
                ? const Center(
                    child: Text(
                      "Cart is empty",
                      style: TextStyle(fontSize: 16),
                    ),
                  )
                : Column(
                    children: [
                      Expanded(
                        child: ListView.builder(
                          padding: const EdgeInsets.all(12),
                          itemCount: items.length,
                          itemBuilder: (context, index) {
                            final item = items[index];
                            return Card(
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
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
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
                                            "\$${(item.price).toStringAsFixed(2)}",
                                            style: const TextStyle(
                                              color: Colors.grey,
                                              fontSize: 14,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [
                                        IconButton(
                                          icon: const Icon(
                                            Icons.delete,
                                            color: AppColors.darkTextSecondary,
                                          ),
                                          onPressed: () {
                                            context.read<CartBloc>().add(
                                              RemoveItem(uid, item.id),
                                            );
                                          },
                                        ),
                                        Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            IconButton(
                                              icon: const Icon(Icons.remove),
                                              onPressed: () {
                                                if (item.qty > 1) {
                                                  context.read<CartBloc>().add(
                                                    UpdateQty(
                                                      uid,
                                                      item.id,
                                                      item.qty - 1,
                                                    ),
                                                  );
                                                } else {
                                                  // qty = 1 bo'lsa elementni o'chiramiz
                                                  context.read<CartBloc>().add(
                                                    RemoveItem(uid, item.id),
                                                  );
                                                }
                                              },
                                            ),
                                            Text("${item.qty}"),
                                            IconButton(
                                              icon: const Icon(Icons.add),
                                              onPressed: () {
                                                context.read<CartBloc>().add(
                                                  UpdateQty(
                                                    uid,
                                                    item.id,
                                                    item.qty + 1,
                                                  ),
                                                );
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
                          },
                        ),
                      ),

                      // 🔽 Quyidagi umumiy hisob va button
                      Container(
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
                                  "Jami (${items.length} mahsulot):",
                                  style: const TextStyle(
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
                                    title: const Text("Checkout"),
                                    content: const Text(
                                      "Cash on Delivery confirmed!",
                                    ),
                                    actions: [
                                      TextButton(
                                        onPressed: () {
                                          Navigator.pop(context);
                                          // agar Checkout event mavjud bo'lsa uni chaqiring
                                          // context.read<CartBloc>().add(CheckoutCart(uid));
                                        },
                                        child: const Text("OK"),
                                      ),
                                    ],
                                  ),
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                minimumSize: const Size(double.infinity, 50),
                                backgroundColor: AppColors.primary,
                              ),
                              child: const Text(
                                "Rasmiylashtirish",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
          );
        } else if (state is CartError) {
          return Scaffold(
            body: Center(child: Text("Xatolik: ${state.message}")),
          );
        } else {
          // boshqa holatlar uchun fallback: yuklashni boshlaymiz
          // (umid qilamanki initState()da LoadCart yuborilgan bo'ladi)
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
      },
    );
  }
}
