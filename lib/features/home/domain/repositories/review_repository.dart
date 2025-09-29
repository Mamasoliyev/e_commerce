import '../entities/review.dart';

abstract class ReviewRepository {
  Future<void> addReview(String productId, Review review);
  Stream<List<Review>> getReviews(String productId);
}
