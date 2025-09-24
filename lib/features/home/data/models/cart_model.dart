
import 'package:e_commerce/features/home/domain/entities/cart_itom.dart';

class CartItemModel extends CartItem {
  const CartItemModel({
    required super.id,
    required super.name,
    required super.imageUrl,
    required super.price,
    required super.quantity,
  });

  factory CartItemModel.fromEntity(CartItem item) {
    return CartItemModel(
      id: item.id,
      name: item.name,
      imageUrl: item.imageUrl,
      price: item.price,
      quantity: item.quantity,
    );
  }
}
