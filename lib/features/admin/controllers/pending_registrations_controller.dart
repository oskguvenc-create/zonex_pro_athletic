import 'package:cloud_firestore/cloud_firestore.dart';

class PendingRegistrationsController {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Stream<QuerySnapshot> streamPending() {
    return _db
        .collection('pending_registrations')
        .where('status', isEqualTo: 'pending')
        .orderBy('createdAt', descending: true)
        .snapshots();
  }

  Future<void> reject(String id) async {
    await _db.collection('pending_registrations').doc(id).update({
      'status': 'rejected',
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> approve(String id) async {
    // Şimdilik sadece approved yapıyoruz.
    // (İleride: admin panelde username+password üretip auth user açma adımını buraya ekleyeceğiz.)
    await _db.collection('pending_registrations').doc(id).update({
      'status': 'approved',
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }
}
