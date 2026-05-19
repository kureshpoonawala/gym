import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Future<void> userdata({
    required String? gender,
    required int? age,
    required int? height,
    required int? weight
  }) async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user != null) {
        // Use SetOptions(merge: true) to ensure we don't overwrite the username
        // that was saved during signup.
        await _db.collection("users").doc(user.uid).set({
          "email": user.email,
          "gender": gender,
          "age": age,
          "height": height,
          "weight": weight,
          "updated_at": FieldValue.serverTimestamp(),
        }, SetOptions(merge: true));
      } else {
        throw "user not logged in";
      }
    } catch (e) {
      throw e.toString();
    }
  }

  Future<bool> isprofilecomplete() async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) return false;

      final doc = await _db.collection("users").doc(user.uid).get();
      if (!doc.exists) return false;

      final data = doc.data();
      if (data == null ||
          data["gender"] == null ||
          data["age"] == null ||
          data["height"] == null ||
          data["weight"] == null) {
        return false;
      }
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<Map<String, dynamic>?> getuserdata() async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) return null;
      final doc = await _db.collection("users").doc(user.uid).get();
      if (!doc.exists) return null;
      return doc.data();
    } catch (e) {
      throw e.toString();
    }
  }
}
