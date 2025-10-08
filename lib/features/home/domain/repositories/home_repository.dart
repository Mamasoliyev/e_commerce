import 'package:e_commerce/features/home/domain/entities/cart_item.dart';

import '../entities/product.dart';
import '../entities/category.dart';
import '../entities/banner.dart';

abstract class HomeRepository {

  //Home
  Future<List<Product>> getProducts();
  Future<List<Category>> getCategories();
  Future<List<BannerEntity>> getBanners();

  //Wishlist
  Future<List<String>> getWishlist(String uid);
  Future<void> addToWishlist(String uid, String productId);
  Future<void> removeFromWishlist(String uid, String productId);

  //Cart 
  Future<List<CartItem>> getCart(String uid);
  Future<void> addToCart(String uid, CartItem item);
  Future<void> removeFromCart(String uid, String cartItemId);
  Future<void> updateQuantity(String uid, String cartItemId, int qty);
  Future<void> clearCart(String uid);
  Future<Product?> getProductById(String productId);
}
