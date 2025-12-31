import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/admin/pages/admin_dashboard_page.dart';
import '../../features/performance/pages/performance_dashboard_page.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/admin/dashboard',
  routes: [
    GoRoute(
      path: '/',
      redirect: (_, __) => '/admin/dashboard',
    ),
    GoRoute(
      path: '/admin/dashboard',
      builder: (context, state) => const AdminDashboardPage(),
    ),

    // ✅ ASIL PERFORMANCE ROUTE
    GoRoute(
      path: '/admin/performance',
      builder: (context, state) => const PerformanceDashboardPage(),
    ),

    // ✅ ESKİ / KARTLARIN KULLANDIĞI ROUTE (ALIAS)
    GoRoute(
      path: '/performance/dashboard',
      redirect: (_, __) => '/admin/performance',
    ),
  ],
);
