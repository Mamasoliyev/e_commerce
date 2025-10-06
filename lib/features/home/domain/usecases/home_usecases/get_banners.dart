import '../../entities/banner.dart';
import '../../repositories/home_repository.dart';

class GetBanners {
  final HomeRepository repo;

  GetBanners(this.repo);

  Future<List<BannerEntity>> call() async {
    return await repo.getBanners();
  }
}
