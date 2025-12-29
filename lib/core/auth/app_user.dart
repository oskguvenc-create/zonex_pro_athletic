import "user_role.dart";

class AppUser {
  const AppUser({
    required this.uid,
    required this.role,
  });

  final String uid;
  final UserRole role;
}
