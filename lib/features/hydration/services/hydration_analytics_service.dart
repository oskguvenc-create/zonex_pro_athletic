import '../models/hydration_log.dart';

enum HydrationRange { daily, weekly, monthly }

class HydrationAnalyticsResult {
  final double averageHydration;
  final double riskPercent;
  final int worstUrineLevel;

  const HydrationAnalyticsResult({
    required this.averageHydration,
    required this.riskPercent,
    required this.worstUrineLevel,
  });
}

class HydrationAnalyticsService {
  /// 🔄 BUGÜN: Mock veri
  /// 🔜 YARIN: Firestore query
  static Future<List<HydrationLog>> loadLogs({
    required List<String> athleteIds,
    required DateTime from,
    required DateTime to,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 120));

    final now = DateTime.now();
    return List.generate(14, (i) {
      return HydrationLog(
        athleteId: athleteIds.first,
        date: now.subtract(Duration(days: i)),
        urineLevel: 4 + (i % 4),
        waterLiters: 1.8 + (i % 3) * 0.3,
      );
    });
  }

  static HydrationAnalyticsResult aggregate(List<HydrationLog> logs) {
    if (logs.isEmpty) {
      return const HydrationAnalyticsResult(
        averageHydration: 0,
        riskPercent: 0,
        worstUrineLevel: 0,
      );
    }

    final avgWater =
        logs.map((e) => e.waterLiters).reduce((a, b) => a + b) / logs.length;

    final worst = logs.map((e) => e.urineLevel).reduce((a, b) => a > b ? a : b);

    final risk = (worst / 8) * 100;

    return HydrationAnalyticsResult(
      averageHydration: avgWater,
      riskPercent: risk,
      worstUrineLevel: worst,
    );
  }
}
