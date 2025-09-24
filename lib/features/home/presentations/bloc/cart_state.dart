import 'package:e_commerce/features/home/domain/entities/cart_itom.dart';

class CartState {
  final List<CartItem> items;
  final double total;

  const CartState({this.items = const [], this.total = 0});

  CartState copyWith({List<CartItem>? items, double? total}) {
    return CartState(
      items: items ?? this.items,
      total: total ?? this.total,
    );
  }
}
