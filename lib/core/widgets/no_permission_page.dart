import 'package:flutter/material.dart';

class NoPermissionPage extends StatelessWidget {
  const NoPermissionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Eriþim Yok')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Text(
            '? Bu modüle eriþim yetkiniz yok.\n'
            'Lütfen yöneticinizle iletiþime geçin.',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
      ),
    );
  }
}
