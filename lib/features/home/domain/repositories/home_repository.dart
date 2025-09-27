import '../entities/product.dart';
import '../entities/category.dart';
import '../entities/banner.dart';

abstract class HomeRepository {
  Future<List<Product>> getProducts();
  Future<List<Category>> getCategories();
  Future<List<BannerEntity>> getBanners();
  Future<List<String>> getWishlist(String uid);
  Future<void> addToWishlist(String uid, String productId);
  Future<void> removeFromWishlist(String uid, String productId);
}
