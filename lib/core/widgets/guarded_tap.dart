import 'package:flutter/widgets.dart';
import '../permissions/permission_service.dart';
import 'no_permission_dialog.dart';

/// FAZ 3.2 — Guarded Tap Helper
/// --------------------------------------
/// UI'de týklamayý yetkiye göre yakalar
/// - Yetki varsa: onAllowed
/// - Yoksa: standart NoPermissionDialog
class GuardedTap {
  static VoidCallback build(
    BuildContext context, {
    required String permission,
    required VoidCallback onAllowed,
  }) {
    return () {
      final ok = PermissionService.instance.has(permission);
      if (!ok) {
        NoPermissionDialog.show(context);
        return;
      }
      onAllowed();
    };
  }
}
