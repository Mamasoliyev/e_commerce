import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/review_model.dart';

abstract class ReviewRemoteDataSource {
  Future<void> addReview(String productId, ReviewModel review);
  Stream<List<ReviewModel>> getReviews(String productId);
}

class ReviewRemoteDataSourceImpl implements ReviewRemoteDataSource {
  final FirebaseFirestore firestore;
  ReviewRemoteDataSourceImpl(this.firestore);

  @override
  Future<void> addReview(String productId, ReviewModel review) async {
    final doc = firestore
        .collection('products')
        .doc(productId)
        .collection('reviews')
        .doc(review.id);

    await doc.set(review.toMap());
  }

  @override
  Stream<List<ReviewModel>> getReviews(String productId) {
    return firestore
        .collection('products')
        .doc(productId)
        .collection('reviews')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map((doc) => ReviewModel.fromMap(doc.data())).toList());
  }
}
