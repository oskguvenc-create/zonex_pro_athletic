import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../layouts/admin_shell.dart';
import '../../features/admin/pages/admin_dashboard_page.dart';
import '../../features/performance/pages/performance_dashboard_page.dart';
import '../../features/hydration/pages/hydration_analytics_page.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/admin/dashboard',
  routes: [
    ShellRoute(
      builder: (context, state, child) {
        return AdminShell(child: child);
      },
      routes: [
        GoRoute(
          path: '/admin/dashboard',
          builder: (context, state) => const AdminDashboardPage(),
        ),
        GoRoute(
          path: '/admin/performance',
          builder: (context, state) => const PerformanceDashboardPage(),
          routes: [
            GoRoute(
              path: 'hydration',
              builder: (context, state) =>
                  const HydrationAnalyticsPage(),
            ),
          ],
        ),
      ],
    ),
  ],
);
