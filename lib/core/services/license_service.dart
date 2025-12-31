import 'package:cloud_firestore/cloud_firestore.dart';

class LicenseService {
  final FirebaseFirestore _db;

  LicenseService({FirebaseFirestore? db}) : _db = db ?? FirebaseFirestore.instance;

  /// Setup gate: sistemde super admin var mı?
  Future<bool> hasSuperAdmin() async {
    final q = await _db
        .collection('users')
        .where('role', isEqualTo: 'admin')
        .where('isSuperAdmin', isEqualTo: true)
        .limit(1)
        .get();
    return q.docs.isNotEmpty;
  }

  /// Serial doğrulama:
  /// - DEMO-LOCAL => local demo (Firestore'suz geçer)
  /// - aksi halde license_keys/{SERIAL} dokümanı: { isActive: true, used: false }
  Future<void> validateSerial(String serial) async {
    final s = serial.trim().toUpperCase();
    if (s == 'DEMO-LOCAL') return;

    final ref = _db.collection('license_keys').doc(s);
    final snap = await ref.get();
    if (!snap.exists) {
      throw Exception('Serial bulunamadı. (DEMO için DEMO-LOCAL yazabilirsin)');
    }
    final data = snap.data() as Map<String, dynamic>;
    if ((data['isActive'] ?? false) != true) {
      throw Exception('Serial pasif.');
    }
    if ((data['used'] ?? false) == true) {
      throw Exception('Serial daha önce kullanılmış.');
    }
  }

  Future<void> markUsed(String serial, String uid, String email) async {
    final s = serial.trim().toUpperCase();
    if (s == 'DEMO-LOCAL') return;

    final ref = _db.collection('license_keys').doc(s);
    await _db.runTransaction((tx) async {
      final snap = await tx.get(ref);
      if (!snap.exists) throw Exception('Serial bulunamadı.');
      final data = snap.data() as Map<String, dynamic>;
      if ((data['used'] ?? false) == true) throw Exception('Serial daha önce kullanılmış.');

      tx.update(ref, {
        'used': true,
        'usedAt': FieldValue.serverTimestamp(),
        'usedByUid': uid,
        'usedByEmail': email,
      });
    });
  }
}
