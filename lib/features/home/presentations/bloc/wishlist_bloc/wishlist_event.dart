import 'package:equatable/equatable.dart';

abstract class WishlistEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadWishlist extends WishlistEvent {
  final String uid;
  LoadWishlist(this.uid);

  @override
  List<Object?> get props => [uid];
}

class ToggleWishlistEvent extends WishlistEvent {
  final String uid;
  final String productId;
  final bool isLiked;
  ToggleWishlistEvent(this.uid, this.productId, this.isLiked);

  @override
  List<Object?> get props => [uid, productId, isLiked];
}
