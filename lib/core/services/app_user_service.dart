import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/app_user.dart';

class AppUserService {
  AppUserService._internal();

  static final AppUserService instance = AppUserService._internal();

  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Future<AppUser> getCurrentUserProfile() async {
    final u = _auth.currentUser;
    if (u == null) {
      throw StateError('No authenticated user.');
    }

    final doc = await _db.collection('users').doc(u.uid).get();
    if (!doc.exists || doc.data() == null) {
      throw StateError('User profile not found in Firestore: users/');
    }

    return AppUser.fromMap(doc.id, doc.data()!);
  }
}
