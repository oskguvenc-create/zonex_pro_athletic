import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../core/models/app_user.dart';

class Athlete {
  final String id;
  final String userId;
  final String teamId;
  final String name;
  final String position;
  final int heightCm;
  final int weightKg;
  final bool isActive;

  const Athlete({
    required this.id,
    required this.userId,
    required this.teamId,
    required this.name,
    required this.position,
    required this.heightCm,
    required this.weightKg,
    required this.isActive,
  });

  factory Athlete.fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final d = doc.data() ?? <String, dynamic>{};
    return Athlete(
      id: doc.id,
      userId: (d['userId'] ?? '').toString(),
      teamId: (d['teamId'] ?? '').toString(),
      name: (d['name'] ?? '').toString(),
      position: (d['position'] ?? '').toString(),
      heightCm: (d['heightCm'] ?? 0) is int ? (d['heightCm'] ?? 0) as int : int.tryParse('') ?? 0,
      weightKg: (d['weightKg'] ?? 0) is int ? (d['weightKg'] ?? 0) as int : int.tryParse('') ?? 0,
      isActive: (d['isActive'] ?? true) == true,
    );
  }
}

class AthleteService {
  AthleteService._internal();

  static final AthleteService instance = AthleteService._internal();

  final FirebaseFirestore _db = FirebaseFirestore.instance;

  /// Admin: all athletes (optionally activeOnly)
  /// Coach: only athletes in currentUser.teamIds
  Stream<List<Athlete>> streamAthletesForUser({
    required AppUser currentUser,
    bool activeOnly = true,
  }) {
    Query<Map<String, dynamic>> q = _db.collection('athletes');

    if (activeOnly) {
      q = q.where('isActive', isEqualTo: true);
    }

    if (currentUser.role == 'admin') {
      return q.snapshots().map((snap) => snap.docs.map(Athlete.fromDoc).toList());
    }

    if (currentUser.role == 'coach') {
      // Firestore whereIn limit: 10. Team sayısı 10+ olursa FAZ-4'te query stratejisi genişletilir.
      final teamIds = currentUser.teamIds.take(10).toList();
      if (teamIds.isEmpty) {
        return const Stream<List<Athlete>>.empty();
      }
      final qCoach = q.where('teamId', whereIn: teamIds);
      return qCoach.snapshots().map((snap) => snap.docs.map(Athlete.fromDoc).toList());
    }

    // athlete role: this screen should be blocked by guards; return empty for safety
    return const Stream<List<Athlete>>.empty();
  }

  /// Add athlete:
  /// - Creates athletes doc
  /// - Creates users doc for pseudo user profile (role=athlete)
  /// - Updates team athleteIds array (append)
  Future<void> addAthlete({
    required AppUser actor,
    required String teamId,
    required String name,
    required String position,
    required int heightCm,
    required int weightKg,
  }) async {
    if (actor.role != 'admin' && actor.role != 'coach') {
      throw StateError('Only admin/coach can add athletes.');
    }
    if (actor.role == 'coach' && !actor.teamIds.contains(teamId)) {
      throw StateError('Coach cannot add athlete to a different team.');
    }

    final batch = _db.batch();

    // pseudo user id (not FirebaseAuth user)
    final userRef = _db.collection('users').doc();
    final athleteRef = _db.collection('athletes').doc();

    batch.set(userRef, {
      'uid': userRef.id,
      'role': 'athlete',
      'displayName': name,
      'email': '',
      'photoUrl': null,
      'teamIds': [teamId],
      'createdAt': FieldValue.serverTimestamp(),
      'isActive': true,
    });

    batch.set(athleteRef, {
      'userId': userRef.id,
      'teamId': teamId,
      'name': name,
      'birthDate': null,
      'position': position,
      'heightCm': heightCm,
      'weightKg': weightKg,
      'isActive': true,
    });

    final teamRef = _db.collection('teams').doc(teamId);
    batch.update(teamRef, {
      'athleteIds': FieldValue.arrayUnion([athleteRef.id]),
    });

    await batch.commit();
  }

  /// Soft deactivate athlete (no delete)
  Future<void> deactivateAthlete({
    required AppUser actor,
    required Athlete athlete,
  }) async {
    if (actor.role != 'admin' && actor.role != 'coach') {
      throw StateError('Only admin/coach can deactivate athletes.');
    }
    if (actor.role == 'coach' && !actor.teamIds.contains(athlete.teamId)) {
      throw StateError('Coach cannot deactivate athlete from a different team.');
    }

    await _db.collection('athletes').doc(athlete.id).update({'isActive': false});
  }
}
