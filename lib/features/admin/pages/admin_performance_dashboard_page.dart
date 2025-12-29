import 'package:flutter/material.dart';

class AdminPerformanceDashboardPage extends StatelessWidget {
  const AdminPerformanceDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF071A2E),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 7,
              mainAxisSpacing: 14,
              crossAxisSpacing: 14,
              childAspectRatio: 2.8,
              children: const [
                _ModuleCard(title: 'Hydration', subtitle: 'Gï¿½nlï¿½k sï¿½vï¿½', icon: Icons.water_drop_rounded),
                _ModuleCard(title: 'Sleep', subtitle: 'Uyku & kalite', icon: Icons.nightlight_round),
                _ModuleCard(title: 'Nutrition', subtitle: 'Beslenme', icon: Icons.restaurant_rounded),
                _ModuleCard(title: 'RPE', subtitle: 'Algï¿½lanan yï¿½k', icon: Icons.speed_rounded),
                _ModuleCard(title: 'Injury', subtitle: 'Sakatlï¿½k', icon: Icons.healing_rounded),
                _ModuleCard(title: 'Performance', subtitle: 'Fiziksel veriler', icon: Icons.trending_up_rounded),
                _ModuleCard(title: 'Attendance', subtitle: 'Devam', icon: Icons.check_circle_outline_rounded),
                _ModuleCard(title: 'Tests', subtitle: 'Testler', icon: Icons.fact_check_rounded),
                _ModuleCard(title: 'Players', subtitle: 'Sporcu profili', icon: Icons.person_rounded),
                _ModuleCard(title: 'Exercise Library', subtitle: 'Egzersiz', icon: Icons.fitness_center_rounded),
                _ModuleCard(title: 'Weekly Plan', subtitle: 'Haftalï¿½k plan', icon: Icons.calendar_view_week_rounded),
                _ModuleCard(title: 'Season Plan', subtitle: 'Sezon planï¿½', icon: Icons.timeline_rounded),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ModuleCard extends StatefulWidget {
  const _ModuleCard({
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  final String title;
  final String subtitle;
  final IconData icon;

  @override
  State<_ModuleCard> createState() => _ModuleCardState();
}

class _ModuleCardState extends State<_ModuleCard> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        curve: Curves.easeOut,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          color: const Color(0xFF0B223A),
          border: Border.all(
            color: _hover ? const Color(0xFF2F86FF) : Colors.white10,
            width: 1,
          ),
          boxShadow: [
            if (_hover)
              const BoxShadow(
                color: Color(0x552F86FF),
                blurRadius: 22,
                spreadRadius: -6,
              )
            else
              const BoxShadow(
                color: Color(0x66000000),
                blurRadius: 14,
                offset: Offset(0, 8),
              ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.06),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(widget.icon, color: Colors.white, size: 22),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    widget.subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Color(0xFFB7C3D6),
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
