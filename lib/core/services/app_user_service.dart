import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AppUserService {
  AppUserService._();
  static final instance = AppUserService._();

  Map<String, dynamic>? currentUser;

  Future<void> loadUser(String uid) async {
    final doc = await FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .get();

    if (doc.exists) {
      currentUser = doc.data();
    }
  }

  String? get role => currentUser?['role'];
}
