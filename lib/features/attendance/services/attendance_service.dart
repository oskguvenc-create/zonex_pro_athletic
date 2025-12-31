import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../core/models/app_user.dart';

enum AttendanceStatus { present, absent, excused }

class AttendanceService {
  AttendanceService._();
  static final AttendanceService instance = AttendanceService._();

  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Future<void> mark({
    required AppUser me,
    required String athleteId,
    required String teamId,
    required DateTime date,
    required AttendanceStatus status,
  }) async {
    if (me.role != 'admin' && me.role != 'coach') {
      throw StateError('Not allowed');
    }

    if (me.role == 'coach' && !me.teamIds.contains(teamId)) {
      throw StateError('Coach cannot mark other team');
    }

    final day = DateTime(date.year, date.month, date.day);

    final query = await _db
        .collection('attendance')
        .where('athleteId', isEqualTo: athleteId)
        .where('date', isEqualTo: Timestamp.fromDate(day))
        .limit(1)
        .get();

    if (query.docs.isEmpty) {
      await _db.collection('attendance').add({
        'athleteId': athleteId,
        'teamId': teamId,
        'date': Timestamp.fromDate(day),
        'status': status.name,
        'markedBy': me.uid,
        'createdAt': FieldValue.serverTimestamp(),
      });
    } else {
      await query.docs.first.reference.update({
        'status': status.name,
        'markedBy': me.uid,
      });
    }
  }
}

