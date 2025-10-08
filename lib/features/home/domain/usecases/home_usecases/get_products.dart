import '../../entities/product.dart';
import '../../repositories/home_repository.dart';

class GetProducts {
  final HomeRepository repo;

  GetProducts(this.repo);

  Future<List<Product>> call() async {
    return await repo.getProducts();
  }
}
