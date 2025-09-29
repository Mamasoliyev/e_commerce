import 'package:e_commerce/features/home/domain/entities/review.dart';
import 'package:equatable/equatable.dart';

abstract class ReviewEvent extends Equatable {
  const ReviewEvent();

  @override
  List<Object?> get props => [];
}

/// Tashqi (UI) event: product uchun review qo'shish
class AddReviewEvent extends ReviewEvent {
  final String productId;
  final Review review;

  const AddReviewEvent({required this.productId, required this.review});

  @override
  List<Object?> get props => [productId, review];
}

/// Tashqi (UI) event: product reviewlarini olish (streamga obuna bo'lish)
class GetReviewsEvent extends ReviewEvent {
  final String productId;

  const GetReviewsEvent(this.productId);

  @override
  List<Object?> get props => [productId];
}

/// Ichki event: streamdan yangi list kelganda Bloc ichida ishlatamiz
class ReviewsUpdatedEvent extends ReviewEvent {
  final List<Review> reviews;

  const ReviewsUpdatedEvent(this.reviews);

  @override
  List<Object?> get props => [reviews];
}

/// Ichki event: stream yoki data error bo'lganda
class ReviewsErrorEvent extends ReviewEvent {
  final String message;
  const ReviewsErrorEvent(this.message);

  @override
  List<Object?> get props => [message];
}
