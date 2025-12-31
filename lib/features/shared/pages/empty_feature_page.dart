import 'package:flutter/material.dart';
import '../widgets/app_scaffold.dart';

class EmptyFeaturePage extends StatelessWidget {
  final String title;

  const EmptyFeaturePage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: title,
      body: const Center(
        child: Text(
          'Bu modül yakýnda doldurulacak',
          style: TextStyle(
            color: Colors.white54,
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}
