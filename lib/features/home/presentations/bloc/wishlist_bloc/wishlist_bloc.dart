import 'package:e_commerce/features/home/domain/usecases/wishlist_usecases/get_wishlist.dart';
import 'package:e_commerce/features/home/domain/usecases/wishlist_usecases/toggle_wishlist.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'wishlist_event.dart';
import 'wishlist_state.dart';

class WishlistBloc extends Bloc<WishlistEvent, WishlistState> {
  final GetWishlist getWishlist;
  final ToggleWishlist toggleWishlist;

  WishlistBloc(this.getWishlist, this.toggleWishlist)
    : super(const WishlistState()) {
    on<LoadWishlist>(_onLoadWishlist);
    on<ToggleWishlistEvent>(_onToggleWishlist);
  }

  Future<void> _onLoadWishlist(
    LoadWishlist event,
    Emitter<WishlistState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));
    try {
      final wishlist = await getWishlist(event.uid);
      emit(state.copyWith(isLoading: false, wishlistIds: wishlist));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  Future<void> _onToggleWishlist(
    ToggleWishlistEvent event,
    Emitter<WishlistState> emit,
  ) async {
    try {
      await toggleWishlist(event.uid, event.productId, event.isLiked);
      // local update
      final updated = List<String>.from(state.wishlistIds);
      if (event.isLiked) {
        updated.remove(event.productId);
      } else {
        updated.add(event.productId);
      }
      emit(state.copyWith(wishlistIds: updated));
    } catch (e) {
      emit(state.copyWith(error: e.toString()));
    }
  }
}
