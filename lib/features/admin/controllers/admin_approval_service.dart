import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../core/utils/password_generator.dart';

class AdminApprovalService {
  final _auth = FirebaseAuth.instance;
  final _db = FirebaseFirestore.instance;

  Future<void> approveRegistration(String docId) async {
    final snap =
        await _db.collection('pending_registrations').doc(docId).get();

    if (!snap.exists) {
      throw Exception('Kayıt bulunamadı');
    }

    final data = snap.data()!;
    final email = data['personal']['email'] as String;
    final role = data['role'] as String;

    final password = PasswordGenerator.generate();

    // ?? AUTH USER OLUŞTUR
    final userCred = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    final uid = userCred.user!.uid;

    // ?? USERS KOLEKSİYONU
    await _db.collection('users').doc(uid).set({
      'email': email,
      'role': role,
      'isActive': true,
      'teamIds': data['teamIds'] ?? [],
      'createdAt': FieldValue.serverTimestamp(),
    });

    // ? PENDING KAPAT
    await _db.collection('pending_registrations').doc(docId).update({
      'status': 'approved',
      'approvedAt': FieldValue.serverTimestamp(),
      'userId': uid,
    });

    // ?? ŞİMDİLİK ŞİFREYİ LOG'LARIZ
    // (WhatsApp / Email bir sonraki adım)
    print('Yeni kullanıcı oluşturuldu:  / ');
  }
}
