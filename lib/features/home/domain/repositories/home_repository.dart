import '../entities/product.dart';
import '../entities/category.dart';
import '../entities/banner.dart';

abstract class HomeRepository {
  Future<List<Product>> getProducts();
  Future<List<Category>> getCategories();
  Future<List<BannerEntity>> getBanners();
}
