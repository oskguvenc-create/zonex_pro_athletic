import 'package:flutter/material.dart';
import '../auth/app_user.dart';
import '../../features/dashboard/dashboard_page.dart';

class RoleRouter extends StatelessWidget {
  final AppUser user;

  const RoleRouter({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    switch (user.role) {
      case 'admin':
        return const DashboardPage(); // admin dashboard
      case 'coach':
        return const DashboardPage(); // coach dashboard
      case 'athlete':
        return const DashboardPage(); // athlete dashboard
      default:
        return const Scaffold(
          body: Center(child: Text('Yetkisiz kullanıcı')),
        );
    }
  }
}
