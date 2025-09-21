import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:e_commerce/features/profile/data/datasources/remote/profile_remote_data_source.dart';
import 'package:e_commerce/features/profile/data/models/order_model.dart';
import 'package:e_commerce/features/profile/data/models/user_model.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:google_sign_in/google_sign_in.dart';

class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  final FirebaseFirestore firestore;
  final FirebaseAuth auth;
  final FirebaseStorage storage;

  ProfileRemoteDataSourceImpl(this.firestore, this.auth, this.storage);

  @override
  Future<UserModel> getUser(String uid) async {
    final doc = await firestore.collection('users').doc(uid).get();
    // read orders subcollection
    final ordersSnap = await firestore
        .collection('users')
        .doc(uid)
        .collection('orders')
        .get();
    final orders = ordersSnap.docs.map((d) => OrderModel.fromDoc(d)).toList();
    return UserModel.fromDoc(doc, ordersFromSub: orders);
  }

  @override
  Future<List<OrderModel>> getUserOrders(String uid) async {
    final snapshot = await firestore
        .collection('users')
        .doc(uid)
        .collection('orders')
        .get();
    return snapshot.docs.map((d) => OrderModel.fromDoc(d)).toList();
  }

  @override
  Future<void> updateUserFields(String uid, Map<String, dynamic> fields) async {
    await firestore.collection('users').doc(uid).update(fields);
  }

  @override
  Future<String> uploadProfileImage(File file, String uid) async {
    final ref = storage.ref().child(
      'users/$uid/profile_${DateTime.now().millisecondsSinceEpoch}.jpg',
    );
    final task = await ref.putFile(file);
    final url = await ref.getDownloadURL();
    return url;
  }

  @override
  Future<void> logout() async {
    await auth.signOut();
    GoogleSignIn().signOut();
  }
}
