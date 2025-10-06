import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:e_commerce/features/home/data/models/cart_item_model.dart';
import 'package:e_commerce/features/home/data/models/product_model.dart';
import 'package:e_commerce/features/home/data/models/category_model.dart';
import 'package:e_commerce/features/home/data/models/banner_model.dart';
import 'package:e_commerce/features/home/data/datasources/home_remote_data_source.dart';

/// Firestore bilan ishlovchi implementatsiya
class HomeRemoteDataSourceImpl implements HomeRemoteDataSource {
  final FirebaseFirestore firestore;

  HomeRemoteDataSourceImpl(this.firestore);

  // 🛍️ Products
  @override
  Future<List<ProductModel>> getProducts() async {
    final query = await firestore.collection('products').get();
    return query.docs
        .map((doc) => ProductModel.fromJson(doc.data(), doc.id))
        .toList();
  }

  @override
  Future<ProductModel?> getProductById(String productId) async {
    try {
      final doc = await firestore.collection('products').doc(productId).get();
      if (!doc.exists) return null;
      return ProductModel.fromJson(doc.data()!, doc.id);
    } catch (e) {
      rethrow;
    }
  }

  // 🏷️ Categories
  @override
  Future<List<CategoryModel>> getCategories() async {
    final query = await firestore.collection('categories').get();
    return query.docs
        .map((doc) => CategoryModel.fromJson(doc.data(), doc.id))
        .toList();
  }

  // 🎏 Banners
  @override
  Future<List<BannerModel>> getBanners() async {
    final query = await firestore
        .collection('banners')
        .where('isActive', isEqualTo: true)
        .get();
    return query.docs
        .map((doc) => BannerModel.fromJson(doc.data(), doc.id))
        .toList();
  }

  // 💖 Wishlist
  @override
  Future<List<String>> getWishlist(String uid) async {
    final userDoc = await firestore.collection('users').doc(uid).get();
    return List<String>.from(userDoc['wishlist'] ?? []);
  }

  @override
  Future<void> addToWishlist(String uid, String productId) async {
    await firestore.collection('users').doc(uid).update({
      'wishlist': FieldValue.arrayUnion([productId]),
    });
  }

  @override
  Future<void> removeFromWishlist(String uid, String productId) async {
    await firestore.collection('users').doc(uid).update({
      'wishlist': FieldValue.arrayRemove([productId]),
    });
  }

  // 🛒 Cart
  @override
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

  @override
  Future<void> addToCart(String uid, CartItemModel item) async {
    final ref = firestore
        .collection('carts')
        .doc(uid)
        .collection('items')
        .doc();
    await ref.set(item.toJson());
  }

  @override
  Future<void> removeFromCart(String uid, String cartItemId) async {
    await firestore
        .collection('carts')
        .doc(uid)
        .collection('items')
        .doc(cartItemId)
        .delete();
  }

  @override
  Future<void> updateQuantity(String uid, String cartItemId, int qty) async {
    await firestore
        .collection('carts')
        .doc(uid)
        .collection('items')
        .doc(cartItemId)
        .update({'qty': qty});
  }

  @override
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
