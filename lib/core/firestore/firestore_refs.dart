import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreRefs {
  static final users =
      FirebaseFirestore.instance.collection('users');

  static final teams =
      FirebaseFirestore.instance.collection('teams');

  static final hydrationLogs =
      FirebaseFirestore.instance.collection('hydration_logs');

  static final aiInsights =
      FirebaseFirestore.instance.collection('ai_insights');
}
