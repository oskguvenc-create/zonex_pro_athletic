import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/hydration_log.dart';

class HydrationService {
  static Future<void> submitHydration(HydrationLog log) async {
    await FirebaseFirestore.instance
        .collection('hydration_logs')
        .add(log.toMap());
  }
}
