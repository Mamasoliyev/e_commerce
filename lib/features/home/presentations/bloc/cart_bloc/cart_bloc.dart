import 'package:e_commerce/features/home/domain/entities/cart_item.dart';
import 'package:e_commerce/features/home/domain/usecases/cart_usecases/get_cart_usecase.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'cart_event.dart';
part 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  final GetCart getCart;
  final AddToCart addToCart;
  final RemoveFromCart removeFromCart;
  final UpdateCartQty updateCartQty;
  final ClearCart clearCart;

  CartBloc({
    required this.getCart,
    required this.addToCart,
    required this.removeFromCart,
    required this.updateCartQty,
    required this.clearCart,
  }) : super(CartInitial()) {
    on<LoadCart>((event, emit) async {
      emit(CartLoading());
      try {
        final items = await getCart(event.uid);
        emit(CartLoaded(items));
      } catch (e) {
        emit(CartError(e.toString()));
      }
    });

    on<AddItem>((event, emit) async {
      if (event.uid.isEmpty) {
        emit(CartError("User ID is invalid"));
        return;
      }
      emit(CartLoading());
      try {
        final newItem = await addToCart(event.uid, event.item);
        final items = await getCart(event.uid);
        emit(CartLoaded(items));
      } catch (e) {
        emit(CartError(e.toString()));
      }
    });

    on<RemoveItem>((event, emit) async {
      try {
        await removeFromCart(event.uid, event.cartItemId);
        if (state is CartLoaded) {
          final currentItems = (state as CartLoaded).items;
          final updatedItems = currentItems
              .where(
                (item) => item.id != event.cartItemId,
              )
              .toList();
          emit(CartLoaded(updatedItems));
        } else {
          emit(CartLoading());
          final items = await getCart(event.uid);
          emit(CartLoaded(items));
        }
      } catch (e) {
        emit(CartError(e.toString()));
      }
    });

    on<UpdateQty>((event, emit) async {
      try {
        if (event.qty < 0) return;
        await updateCartQty(event.uid, event.cartItemId, event.qty);
        if (state is CartLoaded) {
          final currentItems = (state as CartLoaded).items;
          final updatedItems = currentItems.map(
            (item) {
              if (item.id == event.cartItemId) {
                return item.copyWith(qty: event.qty);
              }
              return item;
            },
          ).toList();
          final finalItems = event.qty == 0
              ? updatedItems
                    .where(
                      (item) => item.id != event.cartItemId,
                    )
                    .toList()
              : updatedItems;
          emit(CartLoaded(finalItems));
        } else {
          emit(CartLoading());
          final items = await getCart(event.uid);
          emit(CartLoaded(items));
        }
      } catch (e) {
        emit(CartError(e.toString()));
      }
    });

    on<ClearCartEvent>((event, emit) async {
      try {
        await clearCart(event.uid);
        emit(CartLoaded([]));
      } catch (e) {
        emit(CartError(e.toString()));
      }
    });
  }
}
