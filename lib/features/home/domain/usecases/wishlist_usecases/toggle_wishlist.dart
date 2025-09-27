import 'package:e_commerce/features/home/domain/repositories/home_repository.dart';

class ToggleWishlist {
  final HomeRepository repository;
  ToggleWishlist(this.repository);

  Future<void> call(String uid, String productId, bool isLiked) async {
    if (isLiked) {
      await repository.removeFromWishlist(uid, productId);
    } else {
      await repository.addToWishlist(uid, productId);
    }
  }
}
