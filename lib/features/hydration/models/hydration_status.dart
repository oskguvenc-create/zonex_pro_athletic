enum UrineColor {
  veryLight,
  light,
  medium,
  dark,
  veryDark,
}

enum HydrationRisk {
  optimal,
  good,
  warning,
  risky,
  critical,
}

class HydrationStatus {
  final UrineColor color;
  final HydrationRisk risk;
  final int score;
  final String recommendationKey;

  const HydrationStatus({
    required this.color,
    required this.risk,
    required this.score,
    required this.recommendationKey,
  });

  static HydrationStatus fromUrineColor(UrineColor color) {
    switch (color) {
      case UrineColor.veryLight:
        return const HydrationStatus(
          color: UrineColor.veryLight,
          risk: HydrationRisk.optimal,
          score: 95,
          recommendationKey: 'perfect_hydration',
        );

      case UrineColor.light:
        return const HydrationStatus(
          color: UrineColor.light,
          risk: HydrationRisk.good,
          score: 82,
          recommendationKey: 'good_hydration',
        );

      case UrineColor.medium:
        return const HydrationStatus(
          color: UrineColor.medium,
          risk: HydrationRisk.warning,
          score: 65,
          recommendationKey: 'increase_fluids',
        );

      case UrineColor.dark:
        return const HydrationStatus(
          color: UrineColor.dark,
          risk: HydrationRisk.risky,
          score: 40,
          recommendationKey: 'drink_more_water',
        );

      case UrineColor.veryDark:
        return const HydrationStatus(
          color: UrineColor.veryDark,
          risk: HydrationRisk.critical,
          score: 15,
          recommendationKey: 'urgent_hydration_needed',
        );
    }
  }
}
