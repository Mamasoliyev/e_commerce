
import 'package:e_commerce/features/home/domain/repositories/home_repository.dart';

class GetWishlist {
  final HomeRepository repository;
  GetWishlist(this.repository);

  Future<List<String>> call(String uid) => repository.getWishlist(uid);
}
