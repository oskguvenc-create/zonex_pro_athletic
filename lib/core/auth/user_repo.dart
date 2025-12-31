import "app_user.dart";
import "user_role.dart";

class UserRepo {
  Future<AppUser?> getCurrentUser() async {
    // TODO: Firebase Auth + Firestore bağlanacak
    return const AppUser(
      uid: "debug-user",
      role: UserRole.admin,
    );
  }
}
