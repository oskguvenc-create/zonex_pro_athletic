enum HydrationTrend { up, down, stable }

class HydrationKpi {
  final double avgHydration;   // litre
  final int riskPercent;       // %
  final int worstLevel;        // 1–8
  final HydrationTrend trend;

  const HydrationKpi({
    required this.avgHydration,
    required this.riskPercent,
    required this.worstLevel,
    required this.trend,
  });
}


