import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import '../models/user_model.dart';

class FirebaseAuthDatasource {
  final FirebaseAuth _auth;
  final DatabaseReference _db;

  FirebaseAuthDatasource({
    required FirebaseAuth auth,
    required DatabaseReference databaseRoot, // FirebaseDatabase.instance.ref()
  }) : _auth = auth,
       _db = databaseRoot.child('users');

  // COMMON: save user to Realtime DB
  Future<void> _saveUserToDB(User user) async {
    final model = UserModel(
      uid: user.uid,
      email: user.email,
      displayName: user.displayName,
      photoUrl: user.photoURL,
      phoneNumber: user.phoneNumber,
      createdAt: DateTime.now().toUtc().toIso8601String(),
    );
    await _db.child(user.uid).set(model.toJson());
  }

  // EMAIL
  Future<User?> signInWithEmail(String email, String password) async {
    final res = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    final user = res.user;
    if (user != null) await _saveUserToDB(user);
    return user;
  }

  Future<User?> signUpWithEmail(String email, String password) async {
    final res = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    final user = res.user;
    if (user != null) await _saveUserToDB(user);
    return user;
  }

  // GOOGLE
  Future<User?> signInWithGoogle() async {
    final googleUser = await GoogleSignIn().signIn();
    if (googleUser == null) return null;
    final googleAuth = await googleUser.authentication;
    final credential = GoogleAuthProvider.credential(
      accessToken: googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );
    final res = await _auth.signInWithCredential(credential);
    final user = res.user;
    if (user != null) await _saveUserToDB(user);
    return user;
  }

  // FACEBOOK
  Future<User?> signInWithFacebook() async {
    final result = await FacebookAuth.instance.login();
    if (result.accessToken == null) return null;
    final credential = FacebookAuthProvider.credential(
      result.accessToken!.token,
    );
    final res = await _auth.signInWithCredential(credential);
    final user = res.user;
    if (user != null) await _saveUserToDB(user);
    return user;
  }

  // APPLE
  Future<User?> signInWithApple() async {
    final appleCredential = await SignInWithApple.getAppleIDCredential(
      scopes: [
        AppleIDAuthorizationScopes.email,
        AppleIDAuthorizationScopes.fullName,
      ],
    );
    final oauthCredential = OAuthProvider("apple.com").credential(
      idToken: appleCredential.identityToken,
      accessToken: appleCredential.authorizationCode,
    );
    final res = await _auth.signInWithCredential(oauthCredential);
    final user = res.user;
    if (user != null) await _saveUserToDB(user);
    return user;
  }

  // PHONE: we return verificationId via callback; actual sign-in via verifySmsCode
  Future<void> signInWithPhone({
    required String phoneNumber,
    required Function(String verificationId, int? resendToken) codeSent,
    required Function(FirebaseAuthException) verificationFailed,
  }) async {
    await _auth.verifyPhoneNumber(
      phoneNumber: phoneNumber,
      codeSent: (verificationId, resendToken) =>
          codeSent(verificationId, resendToken),
      verificationFailed: (e) => verificationFailed(e),
      verificationCompleted: (credential) async {
        final res = await _auth.signInWithCredential(credential);
        final user = res.user;
        if (user != null) await _saveUserToDB(user);
      },
      codeAutoRetrievalTimeout: (_) {},
    );
  }

  Future<User?> verifySmsCode(String verificationId, String smsCode) async {
    final credential = PhoneAuthProvider.credential(
      verificationId: verificationId,
      smsCode: smsCode,
    );
    final res = await _auth.signInWithCredential(credential);
    final user = res.user;
    if (user != null) await _saveUserToDB(user);
    return user;
  }

  Future<void> signOut() async {
    await _auth.signOut();
    // optionally clear local DB / cache
  }

  Stream<User?> get authStateChanges => _auth.authStateChanges();
}
