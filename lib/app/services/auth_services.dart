import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// INTERNET CHECK
  Future<bool> hasInternet() async {
    final result = await Connectivity().checkConnectivity();
    return !result.contains(ConnectivityResult.none);
  }

  /// GOOGLE SIGN IN
  Future<UserCredential?> signInWithGoogle() async {
    /// INTERNET CHECK
    if (!(await hasInternet())) {
      throw Exception("no-internet");
    }

    try {
      /// GOOGLE ACCOUNT PICK
      final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();

      if (googleUser == null) {
        throw Exception("cancelled");
      }

      /// GOOGLE AUTH DATA
      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      /// FIREBASE LOGIN
      final UserCredential userCredential = await _auth.signInWithCredential(
        credential,
      );

      final User? user = userCredential.user;

      if (user == null) return null;

      /// CHECK FIRESTORE USER
      final doc = await _firestore.collection("users").doc(user.uid).get();

      if (!doc.exists) {
        /// NEW USER CREATE
        await _firestore.collection("users").doc(user.uid).set({
          "fullName": user.displayName ?? "",

          "email": user.email ?? "",

          "photoUrl": user.photoURL ?? "",

          /// IMPORTANT FIELD
          "provider": "google",

          "address": {
            "street": "",
            "apartment": "",
            "city": "",
            "state": "",
            "postalCode": "",
          },

          "createdAt": FieldValue.serverTimestamp(),
          "updatedAt": FieldValue.serverTimestamp(),
        });
      }

      return userCredential;
    } on FirebaseAuthException catch (e) {
      /// EMAIL ALREADY REGISTERED WITH PASSWORD
      if (e.code == "account-exists-with-different-credential") {
        throw FirebaseAuthException(
          code: "account-exists-with-different-credential",
        );
      }

      rethrow;
    } catch (e) {
      rethrow;
    }
  }

  Future<void> sendPasswordReset(String email) async {
    /// INTERNET CHECK
    final connectivity = await Connectivity().checkConnectivity();

    if (connectivity.contains(ConnectivityResult.none)) {
      throw "no-internet";
    }

    try {
      /// CHECK USER IN FIRESTORE
      final query = await _firestore
          .collection("users")
          .where("email", isEqualTo: email)
          .limit(1)
          .get();

      /// USER NOT FOUND (security)
      if (query.docs.isEmpty) {
        return;
      }

      final userData = query.docs.first.data();

      /// GOOGLE USER BLOCK
      if (userData["provider"] == "google") {
        throw "google-account";
      }

      /// SEND RESET EMAIL
      await _auth.sendPasswordResetEmail(email: email);
    } catch (e) {
      /// FIRESTORE PERMISSION ERROR SAFE HANDLE
      if (e.toString().contains("PERMISSION_DENIED")) {
        return;
      }

      rethrow;
    }
  }
}
