import 'package:e_commerce/features/home/data/models/cart_item_model.dart';
import 'package:e_commerce/features/home/data/models/product_model.dart';
import 'package:e_commerce/features/home/data/models/category_model.dart';
import 'package:e_commerce/features/home/data/models/banner_model.dart';

/// Remote datasource interface — faqat metodlar deklaratsiyasi
abstract class HomeRemoteDataSource {
  // Products
  Future<List<ProductModel>> getProducts();
  Future<ProductModel?> getProductById(String productId);

  // Categories
  Future<List<CategoryModel>> getCategories();

  // Banners
  Future<List<BannerModel>> getBanners();

  // Wishlist
  Future<List<String>> getWishlist(String uid);
  Future<void> addToWishlist(String uid, String productId);
  Future<void> removeFromWishlist(String uid, String productId);

  // Cart
  Future<List<CartItemModel>> getCart(String uid);
  Future<void> addToCart(String uid, CartItemModel item);
  Future<void> removeFromCart(String uid, String cartItemId);
  Future<void> updateQuantity(String uid, String cartItemId, int qty);
  Future<void> clearCart(String uid);
}
