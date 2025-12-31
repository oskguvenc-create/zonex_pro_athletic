import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AdminSidebar extends StatelessWidget {
  const AdminSidebar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 260,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0xFF6A5AE0),
            Color(0xFF7B6EF6),
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Column(
        children: [
          const SizedBox(height: 32),
          const _Logo(),
          const SizedBox(height: 24),

          _SidebarItem(
            icon: Icons.dashboard,
            label: 'Dashboard',
            onTap: () => context.go('/admin'),
          ),
          _SidebarItem(
            icon: Icons.hourglass_bottom,
            label: 'Bekleyen Kayıtlar',
            onTap: () => context.go('/admin/pending'),
          ),
          _SidebarItem(
            icon: Icons.sports_soccer,
            label: 'Sporcular',
            onTap: () {},
          ),
          _SidebarItem(
            icon: Icons.people,
            label: 'Antrenörler',
            onTap: () {},
          ),
          _SidebarItem(
            icon: Icons.groups,
            label: 'Takımlar',
            onTap: () {},
          ),

          const Spacer(),

          _SidebarItem(
            icon: Icons.settings,
            label: 'Ayarlar',
            onTap: () {},
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

class _Logo extends StatelessWidget {
  const _Logo();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: const [
        Icon(Icons.sports, color: Colors.white, size: 40),
        SizedBox(height: 8),
        Text(
          'ZoneX Pro',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}

class _SidebarItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _SidebarItem({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        child: Row(
          children: [
            Icon(icon, color: Colors.white),
            const SizedBox(width: 16),
            Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
