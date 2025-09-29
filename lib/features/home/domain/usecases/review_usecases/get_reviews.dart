
import 'package:e_commerce/features/home/domain/entities/review.dart';
import 'package:e_commerce/features/home/domain/repositories/review_repository.dart';

class GetReviews {
  final ReviewRepository repository;
  GetReviews(this.repository);

  /// Stream of reviews (no Either here because stream errors handled in datasource)
  Stream<List<Review>> call(String productId) {
    return repository.getReviews(productId);
  }
}
