import '../models/hydration_log.dart';
import '../widgets/hydration_trend_chart.dart';

class HydrationLogService {

  static List<HydrationLog> loadMockLogs() {
    final now = DateTime.now();

    return List.generate(14, (i) {
      final urine = 2 + (i % 6);
      final liters = 3.2 - (i * 0.08);

      return HydrationLog(
        date: now.subtract(Duration(days: i)),
        urineLevel: urine,
        hydrationLiters: liters,
        riskScore: _riskFromUrine(urine),
      );
    });
  }

  static double _riskFromUrine(int urine) {
    if (urine <= 2) return 0.0;
    if (urine <= 4) return 0.3;
    if (urine <= 6) return 0.6;
    return 1.0;
  }

  static double avgHydration(List<HydrationLog> logs) =>
      logs.map((e) => e.hydrationLiters).reduce((a, b) => a + b) / logs.length;

  static double avgRisk(List<HydrationLog> logs) =>
      logs.map((e) => e.riskScore).reduce((a, b) => a + b) / logs.length;

  static double worstHydration(List<HydrationLog> logs) =>
      logs.map((e) => e.hydrationLiters).reduce((a, b) => a < b ? a : b);

  static String trend(List<HydrationLog> logs) {
    if (logs.length < 2) return 'STABLE';
    return logs.first.hydrationLiters < logs.last.hydrationLiters
        ? 'DOWN'
        : 'UP';
  }

  static List<HydrationLog> byRange(
    List<HydrationLog> logs,
    HydrationRange range,
  ) {
    switch (range) {
      case HydrationRange.weekly:
        return logs.take(7).toList();
      case HydrationRange.monthly:
        return logs.take(14).toList();
      case HydrationRange.daily:
      default:
        return logs.take(1).toList();
    }
  }
}
