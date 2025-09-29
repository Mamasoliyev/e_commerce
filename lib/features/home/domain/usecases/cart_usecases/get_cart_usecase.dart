import 'package:e_commerce/features/home/domain/entities/cart_item.dart';
import 'package:e_commerce/features/home/domain/repositories/home_repository.dart';

class GetCart {
  final HomeRepository repo;
  GetCart(this.repo);
  Future<List<CartItem>> call(String uid) => repo.getCart(uid);
}

class AddToCart {
  final HomeRepository repo;
  AddToCart(this.repo);
  Future<void> call(String uid, CartItem item) => repo.addToCart(uid, item);
}

class RemoveFromCart {
  final HomeRepository repo;
  RemoveFromCart(this.repo);
  Future<void> call(String uid, String cartItemId) =>
      repo.removeFromCart(uid, cartItemId);
}

class UpdateCartQty {
  final HomeRepository repo;
  UpdateCartQty(this.repo);
  Future<void> call(String uid, String cartItemId, int qty) =>
      repo.updateQuantity(uid, cartItemId, qty);
}

class ClearCart {
  final HomeRepository repo;
  ClearCart(this.repo);
  Future<void> call(String uid) => repo.clearCart(uid);
}
