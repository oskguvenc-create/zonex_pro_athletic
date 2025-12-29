import 'package:flutter/material.dart';

class UnauthorizedPage extends StatelessWidget {
  const UnauthorizedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text(
          'Bu sayfaya erişim yetkiniz yok.',
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
