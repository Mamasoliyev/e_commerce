import 'package:dartz/dartz.dart';
import 'package:e_commerce/core/failures.dart';
import 'package:e_commerce/features/home/domain/entities/review.dart';
import 'package:e_commerce/features/home/domain/repositories/review_repository.dart';

class AddReviewParams {
  final String productId;
  final Review review;

  AddReviewParams({required this.productId, required this.review});
}

class AddReview {
  final ReviewRepository repository;

  AddReview(this.repository);

  /// Returns Either<Failure, Unit>
  Future<Either<Failure, Unit>> call(AddReviewParams params) async {
    try {
      await repository.addReview(params.productId, params.review);
      return right(unit); // import from dartz
    } catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }
}
