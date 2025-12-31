import "package:flutter/material.dart";

class PerformanceDashboardPage extends StatelessWidget {
  const PerformanceDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF0E1320),
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Performance Dashboard",
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 24),
          Expanded(
            child: LayoutBuilder(
              builder: (context, c) {
                final w = c.maxWidth;
                final count =
                    w >= 1400 ? 5 : (w >= 1100 ? 4 : (w >= 800 ? 3 : 2));

                return GridView.count(
                  crossAxisCount: count,
                  crossAxisSpacing: 20,
                  mainAxisSpacing: 20,
                  childAspectRatio: 1.05,
                  children: const [
                    _ModuleCard(title: "Hydration", icon: Icons.water_drop),
                    _ModuleCard(title: "Sleep", icon: Icons.bedtime),
                    _ModuleCard(title: "Nutrition", icon: Icons.restaurant),
                    _ModuleCard(title: "RPE", icon: Icons.speed),
                    _ModuleCard(title: "Injury", icon: Icons.healing),
                    _ModuleCard(title: "Performance", icon: Icons.trending_up),
                    _ModuleCard(title: "Attendance", icon: Icons.check_circle),
                    _ModuleCard(title: "Tests", icon: Icons.assignment),
                    _ModuleCard(title: "Players", icon: Icons.person),
                    _ModuleCard(title: "Exercise Library", icon: Icons.fitness_center),
                    _ModuleCard(title: "Weekly Training Plan", icon: Icons.calendar_view_week),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

/* ---------------- MODULE CARD ---------------- */

class _ModuleCard extends StatefulWidget {
  const _ModuleCard({
    required this.title,
    required this.icon,
  });

  final String title;
  final IconData icon;

  @override
  State<_ModuleCard> createState() => _ModuleCardState();
}

class _ModuleCardState extends State<_ModuleCard> {
  bool hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => hover = true),
      onExit: (_) => setState(() => hover = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        decoration: BoxDecoration(
          color: const Color(0xFF1A2033),
          borderRadius: BorderRadius.circular(18),
          boxShadow: hover
              ? [
                  BoxShadow(
                    color: Colors.blueAccent.withOpacity(0.55),
                    blurRadius: 22,
                    spreadRadius: 1,
                  )
                ]
              : [
                  const BoxShadow(
                    color: Color(0x33000000),
                    blurRadius: 12,
                    offset: Offset(0, 8),
                  )
                ],
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: () {},
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(widget.icon, color: Colors.white, size: 22),
              ),
              const SizedBox(height: 14),
              Text(
                widget.title,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                "Open",
                style: TextStyle(
                  color: Color(0xFF6EA8FF),
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
