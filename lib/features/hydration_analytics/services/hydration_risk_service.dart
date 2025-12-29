import '../models/hydration_risk_item.dart';

class HydrationRiskService {
  static Future<List<HydrationRiskItem>> load({
    required List<String> athleteIds,
    required DateTime from,
  }) async {
    await Future.delayed(const Duration(milliseconds: 400));

    return [
      HydrationRiskItem(
        athleteId: 'athlete_test_01',
        athleteName: 'Player One',
        reason: 'Severe dehydration risk. Immediate action required.',
        riskLevel: 'HIGH',
      ),
      HydrationRiskItem(
        athleteId: 'athlete_test_02',
        athleteName: 'Player Two',
        reason: 'Moderate dehydration symptoms detected.',
        riskLevel: 'MEDIUM',
      ),
    ];
  }
}
