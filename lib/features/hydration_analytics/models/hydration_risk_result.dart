class HydrationRiskResult {
  final String athleteId;
  final String athleteName;
  final double avgLevel;
  final String riskLevel;
  final String aiComment;

  HydrationRiskResult({
    required this.athleteId,
    required this.athleteName,
    required this.avgLevel,
    required this.riskLevel,
    required this.aiComment,
  });
}
