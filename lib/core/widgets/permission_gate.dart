import 'package:flutter/material.dart';
import '../permissions/permission_service.dart';

/// FAZ 2.4 — PermissionGate
/// --------------------------------------
/// UI seviyesinde yetki kontrolü
///
/// MODLAR:
/// - hide            › hiç render etmez
/// - disable         › pasif render eder
/// - allowWithGuard  › tıklamayı yakalar (uyarı FAZ-2.5)
class PermissionGate extends StatelessWidget {
  final String permission;
  final Widget child;
  final PermissionGateMode mode;
  final VoidCallback? onDenied;

  const PermissionGate({
    super.key,
    required this.permission,
    required this.child,
    this.mode = PermissionGateMode.allowWithGuard,
    this.onDenied,
  });

  @override
  Widget build(BuildContext context) {
    final hasPermission =
        PermissionService.instance.has(permission);

    if (hasPermission) {
      return child;
    }

    switch (mode) {
      case PermissionGateMode.hide:
        return const SizedBox.shrink();

      case PermissionGateMode.disable:
        return Opacity(
          opacity: 0.4,
          child: AbsorbPointer(
            child: child,
          ),
        );

      case PermissionGateMode.allowWithGuard:
        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onDenied,
          child: child,
        );
    }
  }
}

enum PermissionGateMode {
  hide,
  disable,
  allowWithGuard,
}
