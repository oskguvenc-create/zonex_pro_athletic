class AppUser {
  final String uid;
  final String role;
  final List<String> teamIds;
  final String? displayName;
  final String? email;
  final bool isActive;

  const AppUser({
    required this.uid,
    required this.role,
    required this.teamIds,
    required this.isActive,
    this.displayName,
    this.email,
  });

  factory AppUser.fromMap(String uid, Map<String, dynamic> data) {
    return AppUser(
      uid: uid,
      role: (data['role'] ?? '').toString(),
      teamIds: (data['teamIds'] as List?)?.map((e) => e.toString()).toList() ?? const [],
      displayName: data['displayName']?.toString(),
      email: data['email']?.toString(),
      isActive: (data['isActive'] ?? true) == true,
    );
  }
}
