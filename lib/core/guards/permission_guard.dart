import 'package:flutter/material.dart';
import '../services/permission_service.dart';
import '../widgets/no_permission_dialog.dart';

class PermissionGuard {
  static bool check({
    required BuildContext context,
    required String module,
    bool showDialog = true,
  }) {
    final canView = PermissionService().canView(module);

    if (!canView && showDialog) {
      showDialog(
        context: context,
        builder: (_) => const NoPermissionDialog(),
      );
    }

    return canView;
  }
}
