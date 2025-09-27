import 'package:cloud_firestore/cloud_firestore.dart';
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
}
