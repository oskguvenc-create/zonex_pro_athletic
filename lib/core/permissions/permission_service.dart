import 'package:flutter/widgets.dart';
import 'permission.dart';
import 'role_permissions.dart';

class PermissionService {
  static bool has(BuildContext context, Permission permission) {
    const role = 'admin'; // şimdilik hardcoded (FAZ-3 kuralı)
    final permissions = rolePermissions[role] ?? [];
    return permissions.contains(permission);
  }
}
