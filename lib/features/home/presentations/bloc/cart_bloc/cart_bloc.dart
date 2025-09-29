
import 'package:e_commerce/features/home/domain/entities/cart_item.dart';
import 'package:e_commerce/features/home/domain/usecases/cart_usecases/get_cart_usecase.dart';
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
      final items = await getCart(event.uid);
      emit(CartLoaded(items));
    });

    on<AddItem>((event, emit) async {
      await addToCart(event.uid, event.item);
      add(LoadCart(event.uid));
    });

    on<RemoveItem>((event, emit) async {
      await removeFromCart(event.uid, event.cartItemId);
      add(LoadCart(event.uid));
    });

    on<UpdateQty>((event, emit) async {
      await updateCartQty(event.uid, event.cartItemId, event.qty);
      add(LoadCart(event.uid));
    });

    on<ClearCartEvent>((event, emit) async {
      await clearCart(event.uid);
      emit(CartLoaded([]));
    });
  }
}
