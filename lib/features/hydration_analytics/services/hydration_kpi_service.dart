class HydrationKpiResult {
  final double avgHydration;
  final double avgRisk;
  final double worstHydration;
  final String trend;

  HydrationKpiResult({
    required this.avgHydration,
    required this.avgRisk,
    required this.worstHydration,
    required this.trend,
  });
}

class HydrationKpiService {
  static Future<HydrationKpiResult> load() async {
    await Future.delayed(const Duration(milliseconds: 300));

    return HydrationKpiResult(
      avgHydration: 2.4,
      avgRisk: 18,
      worstHydration: 1.2,
      trend: 'down',
    );
  }
}
