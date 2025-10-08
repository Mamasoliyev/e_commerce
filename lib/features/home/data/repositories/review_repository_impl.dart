
import 'package:e_commerce/features/home/data/datasources/review_remote_data_source%20(2).dart';
import 'package:e_commerce/features/home/domain/repositories/review_repository.dart';

import '../../domain/entities/review.dart';
import '../models/review_model.dart';

class ReviewRepositoryImpl implements ReviewRepository {
  final ReviewRemoteDataSource remoteDataSource;

  ReviewRepositoryImpl(this.remoteDataSource);

  @override
  Future<void> addReview(String productId, Review review) {
    final model = ReviewModel(
      id: review.id,
      userId: review.userId,
      userName: review.userName,
      comment: review.comment,
      rating: review.rating,
      createdAt: review.createdAt,
    );
    return remoteDataSource.addReview(productId, model);
  }

  @override
  Stream<List<Review>> getReviews(String productId) {
    return remoteDataSource.getReviews(productId);
  }
}
