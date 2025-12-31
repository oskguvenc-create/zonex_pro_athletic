import 'package:cloud_firestore/cloud_firestore.dart';

class QrAthleteRegisterController {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Future<void> submit({
    required String firstName,
    required String lastName,
    required String phone,
    required String email,
    required String teamId,
    required String position,
    required String dominantFoot,
  }) async {
    await _db.collection('pending_registrations').add({
      'role': 'athlete',
      'status': 'pending',
      'createdAt': FieldValue.serverTimestamp(),
      'personal': {
        'firstName': firstName.trim(),
        'lastName': lastName.trim(),
        'phone': phone.trim(),
        'email': email.trim(),
      },
      'athlete': {
        'teamId': teamId,
        'position': position,
        'dominantFoot': dominantFoot,
      }
    });
  }
}
