import 'package:go_router/go_router.dart';
import '../permissions/permission.dart';
import '../permissions/permission_service.dart';

class PermissionGuard {
  static String? check({
    required Permission requiredPermission,
    required GoRouterState state,
    required String fallbackLocation,
  }) {
    final hasPermission =
        PermissionService.has(state.context, requiredPermission);

    if (!hasPermission) {
      return fallbackLocation;
    }

    return null;
  }
}
