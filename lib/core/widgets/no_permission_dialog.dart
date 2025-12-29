import 'package:flutter/material.dart';

/// FAZ 2.5 — No Permission Dialog
/// --------------------------------------
/// Tek tip, kurumsal uyarı dialog'u
///
/// - UI / Route / Button / Card ortak kullanır
/// - Metin merkezi
/// - UX dağılmaz
class NoPermissionDialog {
  static Future<void> show(BuildContext context) async {
    if (!context.mounted) return;

    await showDialog<void>(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          title: const Row(
            children: [
              Icon(Icons.lock_outline),
              SizedBox(width: 8),
              Text('Erişim Engellendi'),
            ],
          ),
          content: const Text(
            '?? Bu modüle erişim yetkiniz bulunmamaktadır.\n'
            'Lütfen yöneticinizle iletişime geçin.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Tamam'),
            ),
          ],
        );
      },
    );
  }
}
