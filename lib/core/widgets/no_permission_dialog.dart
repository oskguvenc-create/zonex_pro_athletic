import 'package:flutter/material.dart';

/// FAZ 2.5 — No Permission Dialog
/// --------------------------------------
/// Tek tip, kurumsal uyarý dialog'u
///
/// - UI / Route / Button / Card ortak kullanýr
/// - Metin merkezi
/// - UX daðýlmaz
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
              Text('Eriþim Engellendi'),
            ],
          ),
          content: const Text(
            '?? Bu modüle eriþim yetkiniz bulunmamaktadýr.\n'
            'Lütfen yöneticinizle iletiþime geçin.',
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
