import '../../domain/entities/product.dart';
import '../../domain/entities/category.dart';
import '../../domain/entities/banner.dart';
import '../../domain/repositories/home_repository.dart';
import '../datasources/home_remote_data_source.dart';

class HomeRepositoryImpl implements HomeRepository {
  final HomeRemoteDataSource remote;

  HomeRepositoryImpl(this.remote);

  @override
  Future<List<Product>> getProducts() => remote.getProducts();

  @override
  Future<List<Category>> getCategories() => remote.getCategories();

  @override
  Future<List<BannerEntity>> getBanners() => remote.getBanners();

   @override
  Future<List<String>> getWishlist(String uid) => remote.getWishlist(uid);

  @override
  Future<void> addToWishlist(String uid, String productId) =>
      remote.addToWishlist(uid, productId);

  @override
  Future<void> removeFromWishlist(String uid, String productId) =>
      remote.removeFromWishlist(uid, productId);
}
