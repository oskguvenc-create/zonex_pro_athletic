import 'package:flutter/material.dart';

enum UserRole { admin, coach, athlete }

class RoleGuard {
  static bool canAccess({
    required UserRole role,
    required List<UserRole> allowed,
  }) {
    return allowed.contains(role);
  }

  static void showNoAccess(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Erişim Engellendi'),
        content: const Text('Bu modüle erişim yetkiniz yok.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Tamam'),
          ),
        ],
      ),
    );
  }
}
