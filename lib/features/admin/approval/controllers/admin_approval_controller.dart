import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../../core/utils/password_generator.dart';

class AdminApprovalController {
  final _db = FirebaseFirestore.instance;
  final _auth = FirebaseAuth.instance;

  Future<void> approve(String docId) async {
    final snap =
        await _db.collection('pending_registrations').doc(docId).get();

    if (!snap.exists) {
      throw Exception('Kayýt bulunamadý');
    }

    final data = snap.data()!;
    final email = data['personal']['email'];
    final role = data['role'];

    final password = PasswordGenerator.generate();

    // 1?? AUTH USER
    final cred = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    final uid = cred.user!.uid;

    // 2?? USERS COLLECTION
    await _db.collection('users').doc(uid).set({
      'email': email,
      'role': role,
      'isActive': true,
      'createdAt': FieldValue.serverTimestamp(),
      if (role == 'athlete') 'athlete': data['athlete'],
      if (role == 'coach') 'coach': data['coach'],
    });

    // 3?? PENDING › APPROVED
    await _db.collection('pending_registrations').doc(docId).update({
      'status': 'approved',
      'approvedAt': FieldValue.serverTimestamp(),
      'userId': uid,
    });

    // ?? ÞÝMDÝLÝK LOG
    print('KULLANICI OLUÞTU ›  | Þifre: ');
  }
}
