import 'package:equatable/equatable.dart';

class WishlistState extends Equatable {
  final List<String> wishlistIds;
  final bool isLoading;
  final String? error;

  const WishlistState({
    this.wishlistIds = const [],
    this.isLoading = false,
    this.error,
  });

  WishlistState copyWith({
    List<String>? wishlistIds,
    bool? isLoading,
    String? error,
  }) {
    return WishlistState(
      wishlistIds: wishlistIds ?? this.wishlistIds,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }

  @override
  List<Object?> get props => [wishlistIds, isLoading, error];
}
