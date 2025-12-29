import 'package:cloud_firestore/cloud_firestore.dart';

class HydrationLog {
  final String athleteId;
  final String teamId;
  final int urineLevel; // 1–8
  final double waterLiters;
  final DateTime date;

  HydrationLog({
    required this.athleteId,
    required this.teamId,
    required this.urineLevel,
    required this.waterLiters,
    required this.date,
  });

  Map<String, dynamic> toMap() {
    return {
      'athleteId': athleteId,
      'teamId': teamId,
      'urineLevel': urineLevel,
      'waterLiters': waterLiters,
      'date': Timestamp.fromDate(date),
      'createdAt': FieldValue.serverTimestamp(),
    };
  }
}
