import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'features/admin/dashboard/admin_dashboard_page.dart';
import 'features/performance/performance_dashboard_page.dart';

final GoRouter appRouter = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const AdminDashboardPage(),
    ),
    GoRoute(
      path: '/performance',
      builder: (context, state) => const PerformanceDashboardPage(),
    ),
  ],
);
