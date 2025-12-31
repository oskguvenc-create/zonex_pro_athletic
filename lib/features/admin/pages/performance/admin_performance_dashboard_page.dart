import 'package:flutter/material.dart';
import '../../../layout/admin_scaffold.dart';

class AdminPerformanceDashboardPage extends StatelessWidget {
  const AdminPerformanceDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AdminScaffold(
      title: 'Performance Dashboard',
      child: Center(
        child: Text(
          'MODÜLLER BURADA OLACAK',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),
    );
  }
}
