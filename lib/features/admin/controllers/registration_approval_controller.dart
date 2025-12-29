import 'package:cloud_firestore/cloud_firestore.dart';

class RegistrationApprovalController {
  final _db = FirebaseFirestore.instance;

  Future<void> approve(String docId) async {
    final ref = _db.collection('pending_registrations').doc(docId);
    final snap = await ref.get();
    if (!snap.exists) return;

    final data = snap.data()!;
    await _db.collection('users').add({
      'role': data['role'],
      'personal': data['personal'],
      if (data['role'] == 'athlete') 'athlete': data['athlete'],
      if (data['role'] == 'coach') 'coach': data['coach'],
      'createdAt': FieldValue.serverTimestamp(),
      'isActive': true,
    });

    await ref.delete();
  }

  Future<void> reject(String docId) async {
    await _db.collection('pending_registrations').doc(docId).delete();
  }
}
