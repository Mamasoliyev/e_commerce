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
}
