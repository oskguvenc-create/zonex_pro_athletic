import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AdminShell extends StatelessWidget {
  final Widget child;

  const AdminShell({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).uri.path;

    final bool hideSidebar = location == '/admin/dashboard';

    return Scaffold(
      body: Row(
        children: [
          if (!hideSidebar)
            Container(
              width: 240,
              color: const Color(0xFF0E1A2B),
              child: Column(
                children: [
                  const SizedBox(height: 40),
                  const Text(
                    'ZoneX Pro',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 40),
                  _NavItem(
                    label: 'Admin Dashboard',
                    onTap: () => context.go('/admin/dashboard'),
                  ),
                  _NavItem(
                    label: 'Performance',
                    onTap: () => context.go('/admin/performance'),
                  ),
                ],
              ),
            ),

          Expanded(child: child),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _NavItem({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(label, style: const TextStyle(color: Colors.white)),
      onTap: onTap,
    );
  }
}
