import 'package:flutter/material.dart';

class PerformanceSideBar extends StatelessWidget {
  const PerformanceSideBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 240,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF020617),
            Color(0xFF020617),
          ],
        ),
      ),
      child: Column(
        children: const [
          SizedBox(height: 24),
          Text(
            'ZoneX ATHLETIC',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w700,
              fontSize: 16,
            ),
          ),
          SizedBox(height: 32),
          _SideItem(icon: Icons.dashboard, label: 'Dashboard'),
          _SideItem(icon: Icons.trending_up, label: 'Performance'),
          _SideItem(icon: Icons.person, label: 'Players'),
          _SideItem(icon: Icons.check_circle, label: 'Attendance'),
          _SideItem(icon: Icons.view_week, label: 'Plans'),
          _SideItem(icon: Icons.bar_chart, label: 'Reports'),
          Spacer(),
          _SideItem(icon: Icons.logout, label: 'Logout'),
          SizedBox(height: 16),
        ],
      ),
    );
  }
}

class _SideItem extends StatelessWidget {
  final IconData icon;
  final String label;

  const _SideItem({
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: Colors.white70, size: 20),
      title: Text(
        label,
        style: const TextStyle(color: Colors.white70),
      ),
      onTap: () {},
    );
  }
}
