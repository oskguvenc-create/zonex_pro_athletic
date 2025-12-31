import 'package:cloud_firestore/cloud_firestore.dart';

class RegisterFirestoreService {
  final _db = FirebaseFirestore.instance;

  Future<void> submitAthlete({
    required String firstName,
    required String lastName,
    required String phone,
    required String email,
    required String teamId,
    required String position,
    required String foot,
  }) async {
    await _db.collection('registrations').add({
      'role': 'athlete',
      'status': 'pending',
      'createdAt': FieldValue.serverTimestamp(),
      'personal': {
        'firstName': firstName,
        'lastName': lastName,
        'phone': phone,
        'email': email,
      },
      'athleteData': {
        'teamId': teamId,
        'position': position,
        'foot': foot,
      },
    });
  }

  Future<void> submitCoach({
    required String firstName,
    required String lastName,
    required String phone,
    required String email,
    required List<String> teamIds,
    required String duty,
  }) async {
    await _db.collection('registrations').add({
      'role': 'coach',
      'status': 'pending',
      'createdAt': FieldValue.serverTimestamp(),
      'personal': {
        'firstName': firstName,
        'lastName': lastName,
        'phone': phone,
        'email': email,
      },
      'coachData': {
        'teamIds': teamIds,
        'duty': duty,
      },
    });
  }
}
