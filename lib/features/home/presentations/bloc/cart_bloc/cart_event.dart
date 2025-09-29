part of 'cart_bloc.dart';

abstract class CartEvent {}

class LoadCart extends CartEvent {
  final String uid;
  LoadCart(this.uid);
}

class AddItem extends CartEvent {
  final String uid;
  final CartItem item;
  AddItem(this.uid, this.item);
}

class RemoveItem extends CartEvent {
  final String uid;
  final String cartItemId;
  RemoveItem(this.uid, this.cartItemId);
}

class UpdateQty extends CartEvent {
  final String uid;
  final String cartItemId;
  final int qty;
  UpdateQty(this.uid, this.cartItemId, this.qty);
}

class ClearCartEvent extends CartEvent {
  final String uid;
  ClearCartEvent(this.uid);
}
