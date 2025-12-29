import 'package:flutter/material.dart';

class NoPermissionPage extends StatelessWidget {
  const NoPermissionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Erişim Yok')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Text(
            '? Bu modüle erişim yetkiniz yok.\n'
            'Lütfen yöneticinizle iletişime geçin.',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
      ),
    );
  }
}
