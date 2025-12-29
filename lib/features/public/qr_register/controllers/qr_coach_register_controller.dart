import 'package:cloud_firestore/cloud_firestore.dart';

class QrCoachRegisterController {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Future<void> submit({
    required String firstName,
    required String lastName,
    required String phone,
    required String email,
    required List<String> teamIds,
    required String jobTitle,
  }) async {
    await _db.collection('pending_registrations').add({
      'role': 'coach',
      'status': 'pending',
      'createdAt': FieldValue.serverTimestamp(),
      'personal': {
        'firstName': firstName.trim(),
        'lastName': lastName.trim(),
        'phone': phone.trim(),
        'email': email.trim(),
      },
      'coach': {
        'teamIds': teamIds,
        'jobTitle': jobTitle,
      }
    });
  }
}
