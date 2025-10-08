import '../../entities/category.dart';
import '../../repositories/home_repository.dart';

class GetCategories {
  final HomeRepository repo;

  GetCategories(this.repo);

  Future<List<Category>> call() async {
    return await repo.getCategories();
  }
}
