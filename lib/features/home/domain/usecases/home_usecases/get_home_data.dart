import '../../entities/product.dart';
import '../../entities/category.dart';
import '../../entities/banner.dart';
import '../../repositories/home_repository.dart';

class GetHomeData {
  final HomeRepository repo;

  GetHomeData(this.repo);

  Future<(List<Product>, List<Category>, List<BannerEntity>)> call() async {
    final products = await repo.getProducts();
    final categories = await repo.getCategories();
    final banners = await repo.getBanners();
    return (products, categories, banners);
  }
}
