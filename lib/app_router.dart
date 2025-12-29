import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'features/admin/pages/admin_home_page.dart';
import 'features/admin/pages/performance/admin_performance_dashboard_page.dart';
import 'features/performance/pages/performance_dashboard_page.dart';
import 'features/hydration/pages/hydration_page.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/admin',
  routes: [

    // ADMIN HOME
    GoRoute(
      path: '/admin',
      builder: (context, state) => const AdminHomePage(),
    ),

    // ADMIN PERFORMANCE DASHBOARD
    GoRoute(
      path: '/admin/performance',
      builder: (context, state) => const AdminPerformanceDashboardPage(),
    ),

    // ADMIN / COACH PERFORMANCE MODULES
    GoRoute(
      path: '/admin/performance/analytics',
      builder: (context, state) => const PerformanceDashboardPage(),
    ),

    GoRoute(
      path: '/admin/performance/hydration',
      builder: (context, state) => const HydrationPage(),
    ),
  ],

  errorBuilder: (context, state) => const Scaffold(
    body: Center(child: Text('Page Not Found')),
  ),
);
