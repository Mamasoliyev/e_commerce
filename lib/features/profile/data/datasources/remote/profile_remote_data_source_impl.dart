// // data/datasources/profile_remote_data_source.dart
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:e_commerce/features/auth/data/models/user_model.dart';
// import 'package:e_commerce/features/profile/data/datasources/remote/profile_remote_data_source.dart';
// import 'package:firebase_auth/firebase_auth.dart';



// class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
//   final FirebaseAuth auth;
//   final FirebaseFirestore firestore;

//   ProfileRemoteDataSourceImpl(this.auth, this.firestore);

//   @override
//   Future<UserModel> getUserProfile() async {
//     final uid = auth.currentUser!.uid;
//     final doc = await firestore.collection('users').doc(uid).get();
//     return UserModel.fromMap(doc.data()!, uid);
//   }

//   @override
//   Future<void> updateUserProfile(UserModel user) async {
//     await firestore.collection('users').doc(user.uid).update(user.toMap());
//     await auth.currentUser!.updateEmail(user.email); // email ham yangilanadi
//     await auth.currentUser!.updateDisplayName(user.name);
//   }

//   @override
//   Future<void> logout() async {
//     await auth.signOut();
//   }
// }
