import 'dart:async';
import 'package:e_commerce/core/failures.dart';
import 'package:e_commerce/features/home/domain/usecases/review_usecases/add_review.dart';
import 'package:e_commerce/features/home/domain/usecases/review_usecases/get_reviews.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dartz/dartz.dart';
import '../../../domain/entities/review.dart';
import 'review_event.dart';
import 'review_state.dart';

class ReviewBloc extends Bloc<ReviewEvent, ReviewState> {
  final AddReview addReview;
  final GetReviews getReviews;

  StreamSubscription<List<Review>>? _reviewsSubscription;

  ReviewBloc({
    required this.addReview,
    required this.getReviews,
  }) : super(ReviewInitial()) {
    on<AddReviewEvent>(_onAddReview);
    on<GetReviewsEvent>(_onGetReviews);
    on<ReviewsUpdatedEvent>(_onReviewsUpdated);
    on<ReviewsErrorEvent>(_onReviewsError);
  }

  // AddReview ishlovchi
  Future<void> _onAddReview(AddReviewEvent event, Emitter<ReviewState> emit) async {
    emit(ReviewLoading());
    final Either<Failure, Unit> result =
        await addReview(AddReviewParams(productId: event.productId, review: event.review));

    result.fold(
      (failure) => emit(ReviewError(failure.message)),
      (_) {
        // muvaffaqiyat — emit ReviewAdded va (istalsa) keyin stream qayta yuklansin
        emit(ReviewAdded());
        // optional: avtomatik ravishda reviews streamni yangilashni talab qilish
        add(GetReviewsEvent(event.productId));
      },
    );
  }

  // GetReviews ishlovchi — streamga obuna bo'lamiz
  Future<void> _onGetReviews(GetReviewsEvent event, Emitter<ReviewState> emit) async {
    emit(ReviewLoading());
    await _reviewsSubscription?.cancel();
    _reviewsSubscription = getReviews(event.productId).listen(
      (reviews) {
        // streamdan kelgan yangi reviews'larni ichki event orqali Bloc ga yuvorish
        add(ReviewsUpdatedEvent(reviews));
      },
      onError: (error) {
        add(ReviewsErrorEvent(error.toString()));
      },
    );
  }

  // Ichki event: streamdan yangilangan reviews
  Future<void> _onReviewsUpdated(ReviewsUpdatedEvent event, Emitter<ReviewState> emit) async {
    emit(ReviewLoaded(event.reviews));
  }

  // Ichki event: stream yoki datasource error
  Future<void> _onReviewsError(ReviewsErrorEvent event, Emitter<ReviewState> emit) async {
    emit(ReviewError(event.message));
  }

  @override
  Future<void> close() {
    _reviewsSubscription?.cancel();
    return super.close();
  }
}
