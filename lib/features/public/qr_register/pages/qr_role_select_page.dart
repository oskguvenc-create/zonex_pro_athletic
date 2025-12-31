import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class QrRoleSelectPage extends StatelessWidget {
  const QrRoleSelectPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Kayıt Türünü Seç')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  width: double.infinity,
                  height: 46,
                  child: ElevatedButton(
                    onPressed: () => context.go('/register/athlete'),
                    child: const Text('Sporcu Kayıt'),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  height: 46,
                  child: ElevatedButton(
                    onPressed: () => context.go('/register/coach'),
                    child: const Text('Antrenör Kayıt'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
