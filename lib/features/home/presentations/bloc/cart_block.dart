import 'package:e_commerce/features/home/domain/entities/cart_itom.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'cart_event.dart';
import 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  CartBloc() : super(const CartState()) {
    on<AddToCart>((event, emit) {
      final existingIndex = state.items.indexWhere((i) => i.id == event.item.id);
      List<CartItem> updatedItems = List.from(state.items);

      if (existingIndex >= 0) {
        final updatedItem = updatedItems[existingIndex].copyWith(
          quantity: updatedItems[existingIndex].quantity + 1,
        );
        updatedItems[existingIndex] = updatedItem;
      } else {
        updatedItems.add(event.item);
      }

      emit(state.copyWith(items: updatedItems, total: _calcTotal(updatedItems)));
    });

    on<RemoveFromCart>((event, emit) {
      final updatedItems = state.items.where((i) => i.id != event.id).toList();
      emit(state.copyWith(items: updatedItems, total: _calcTotal(updatedItems)));
    });

    on<IncreaseQuantity>((event, emit) {
      final updatedItems = state.items.map((i) {
        if (i.id == event.id) {
          return i.copyWith(quantity: i.quantity + 1);
        }
        return i;
      }).toList();
      emit(state.copyWith(items: updatedItems, total: _calcTotal(updatedItems)));
    });

    on<DecreaseQuantity>((event, emit) {
      final updatedItems = state.items.map((i) {
        if (i.id == event.id && i.quantity > 1) {
          return i.copyWith(quantity: i.quantity - 1);
        }
        return i;
      }).toList();
      emit(state.copyWith(items: updatedItems, total: _calcTotal(updatedItems)));
    });

    on<CheckoutCart>((event, emit) {
      emit(const CartState(items: [], total: 0));
    });
  }

  double _calcTotal(List<CartItem> items) {
    return items.fold(0, (sum, item) => sum + item.price * item.quantity);
  }
}
