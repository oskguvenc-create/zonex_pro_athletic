import 'package:flutter/widgets.dart';
import 'permission.dart';
import 'role_permissions.dart';

class PermissionService {
  static bool has(BuildContext context, Permission permission) {
    // TEMP: role mock (FAZ 4'te Firestore'dan gelecek)
    final role = 'admin';

    final permissions = rolePermissions[role] ?? [];
    return permissions.contains(permission);
  }
}
