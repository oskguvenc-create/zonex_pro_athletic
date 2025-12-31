import 'package:flutter/material.dart';

class DashboardModule {
  final String keyName;
  final String title;
  final IconData icon;
  final String route;

  const DashboardModule({
    required this.keyName,
    required this.title,
    required this.icon,
    required this.route,
  });
}

class DashboardGrid extends StatelessWidget {
  const DashboardGrid({super.key});

  static const modules = <DashboardModule>[
    DashboardModule(keyName: 'hydration', title: 'Hydration', icon: Icons.water_drop, route: '/m/hydration'),
    DashboardModule(keyName: 'sleep', title: 'Sleep', icon: Icons.nights_stay, route: '/m/sleep'),
    DashboardModule(keyName: 'nutrition', title: 'Nutrition', icon: Icons.restaurant, route: '/m/nutrition'),
    DashboardModule(keyName: 'rpe', title: 'RPE', icon: Icons.speed, route: '/m/rpe'),
    DashboardModule(keyName: 'injury', title: 'Injury', icon: Icons.healing, route: '/m/injury'),
    DashboardModule(keyName: 'performance', title: 'Performance', icon: Icons.show_chart, route: '/m/performance'),
    DashboardModule(keyName: 'attendance', title: 'Attendance', icon: Icons.how_to_reg, route: '/m/attendance'),
    DashboardModule(keyName: 'tests', title: 'Tests', icon: Icons.assignment_turned_in, route: '/m/tests'),
    DashboardModule(keyName: 'wellness', title: 'Wellness', icon: Icons.favorite, route: '/m/wellness'),
    DashboardModule(keyName: 'exercise', title: 'Exercise Library', icon: Icons.fitness_center, route: '/m/exercise'),
    DashboardModule(keyName: 'training', title: 'Training Plan', icon: Icons.calendar_month, route: '/m/training'),
    DashboardModule(keyName: 'export', title: 'Export & Reports', icon: Icons.file_download, route: '/m/export'),
    DashboardModule(keyName: 'settings', title: 'Settings', icon: Icons.settings, route: '/m/settings'),
  ];

  int _columnsForWidth(double w) {
    if (w >= 1600) return 6;
    if (w >= 1300) return 5;
    if (w >= 1000) return 4;
    if (w >= 700) return 3;
    return 2;
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        final cols = _columnsForWidth(c.maxWidth);
        return GridView.builder(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: cols,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.25,
          ),
          itemCount: modules.length,
          itemBuilder: (context, i) {
            final m = modules[i];
            return _ModuleCard(module: m);
          },
        );
      },
    );
  }
}

class _ModuleCard extends StatelessWidget {
  final DashboardModule module;
  const _ModuleCard({required this.module});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final accent = theme.colorScheme.primary; // ?? CANLI RENK BURADAN

    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: () => Navigator.of(context).pushNamed(module.route),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          gradient: LinearGradient(
            colors: [
              accent.withOpacity(0.18),
              theme.colorScheme.surface.withOpacity(0.12),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          border: Border.all(color: accent.withOpacity(0.35)),
          boxShadow: [
            BoxShadow(
              blurRadius: 18,
              offset: const Offset(0, 10),
              color: accent.withOpacity(0.12),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                module.icon,
                size: 26,
                color: accent, // ?? ikon artýk canlý
              ),
              const SizedBox(height: 8),
              Text(
                module.title,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
