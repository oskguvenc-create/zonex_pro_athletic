class AppUser {
  final String id;
  final String role;
  final List<String> teamIds;

  AppUser({
    required this.id,
    required this.role,
    required this.teamIds,
  });

  factory AppUser.fromMap(String id, Map<String, dynamic> data) {
    return AppUser(
      id: id,
      role: data['role'] ?? 'athlete',
      teamIds: List<String>.from(data['teamIds'] ?? []),
    );
  }

  bool get isAdmin => role == 'admin';
  bool get isCoach => role == 'coach';
  bool get isAthlete => role == 'athlete';
}
