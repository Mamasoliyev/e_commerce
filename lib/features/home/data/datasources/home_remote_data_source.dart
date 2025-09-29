import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:e_commerce/features/home/data/models/cart_item_model.dart';
import '../models/product_model.dart';
import '../models/category_model.dart';
import '../models/banner_model.dart';

class HomeRemoteDataSource {
  final FirebaseFirestore firestore;

  HomeRemoteDataSource(this.firestore);

  Future<List<ProductModel>> getProducts() async {
    final query = await firestore.collection('products').get();
    return query.docs
        .map((doc) => ProductModel.fromJson(doc.data(), doc.id))
        .toList();
  }

  Future<List<CategoryModel>> getCategories() async {
    final query = await firestore.collection('categories').get();
    return query.docs
        .map((doc) => CategoryModel.fromJson(doc.data(), doc.id))
        .toList();
  }

  Future<List<BannerModel>> getBanners() async {
    final query = await firestore
        .collection('banners')
        .where('isActive', isEqualTo: true)
        .get();
    return query.docs
        .map((doc) => BannerModel.fromJson(doc.data(), doc.id))
        .toList();
  }
  

  //Wishlist
  Future<List<String>> getWishlist(String uid) async {
    final userDoc = await firestore.collection('users').doc(uid).get();
    return List<String>.from(userDoc['wishlist'] ?? []);
  }

  Future<void> addToWishlist(String uid, String productId) async {
    await firestore.collection('users').doc(uid).update({
      'wishlist': FieldValue.arrayUnion([productId]),
    });
  }

  Future<void> removeFromWishlist(String uid, String productId) async {
    await firestore.collection('users').doc(uid).update({
      'wishlist': FieldValue.arrayRemove([productId]),
    });
  }

  //Cart
   Future<List<CartItemModel>> getCart(String uid) async {
    final query = await firestore
        .collection('carts')
        .doc(uid)
        .collection('items')
        .get();
    return query.docs
        .map((doc) => CartItemModel.fromJson(doc.data(), doc.id))
        .toList();
  }

  Future<void> addToCart(String uid, CartItemModel item) async {
    final ref = firestore
        .collection('carts')
        .doc(uid)
        .collection('items')
        .doc();
    await ref.set(item.toJson());
  }

  Future<void> removeFromCart(String uid, String cartItemId) async {
    await firestore
        .collection('carts')
        .doc(uid)
        .collection('items')
        .doc(cartItemId)
        .delete();
  }

  Future<void> updateQuantity(String uid, String cartItemId, int qty) async {
    await firestore
        .collection('carts')
        .doc(uid)
        .collection('items')
        .doc(cartItemId)
        .update({'qty': qty});
  }

  Future<void> clearCart(String uid) async {
    final batch = firestore.batch();
    final items = await firestore
        .collection('carts')
        .doc(uid)
        .collection('items')
        .get();
    for (var doc in items.docs) {
      batch.delete(doc.reference);
    }
    await batch.commit();
  }
}
