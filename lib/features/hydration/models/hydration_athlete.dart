class HydrationAthlete {
  final String id;      // örn: athlete_001
  final String name;    // görünen ad
  final String teamId;  // örn: u11
  final String? photoUrl;

  const HydrationAthlete({
    required this.id,
    required this.name,
    required this.teamId,
    this.photoUrl,
  });
}
