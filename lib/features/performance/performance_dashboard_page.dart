import 'package:flutter/material.dart';
import '../shared/widgets/app_scaffold.dart';
import '../shared/pages/empty_feature_page.dart';

class PerformanceDashboardPage extends StatelessWidget {
  const PerformanceDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'Performance Dashboard',
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: GridView.count(
          crossAxisCount: 5,
          crossAxisSpacing: 22,
          mainAxisSpacing: 22,
          childAspectRatio: 1.25,
          children: [
            _card(context, Icons.water_drop, 'Hydration', 'Günlük sıvı', const Color(0xFF22D3EE)),
            _card(context, Icons.bedtime, 'Sleep', 'Uyku & kalite', const Color(0xFF818CF8)),
            _card(context, Icons.restaurant, 'Nutrition', 'Beslenme', const Color(0xFFF59E0B)),
            _card(context, Icons.speed, 'RPE', 'Algılanan yük', const Color(0xFF34D399)),
            _card(context, Icons.healing, 'Injury', 'Sakatlık', const Color(0xFFFB7185)),

            _card(context, Icons.trending_up, 'Performance', 'Fiziksel veriler', const Color(0xFFC084FC)),
            _card(context, Icons.check_circle, 'Attendance', 'Devam / Devamsızlık', const Color(0xFF4ADE80)),
            _card(context, Icons.assignment, 'Tests', 'Testler', const Color(0xFFFACC15)),
            _card(context, Icons.person, 'Players', 'Sporcu profili', const Color(0xFF38BDF8)),
            _card(context, Icons.fitness_center, 'Exercise Library', 'Egzersiz havuzu', const Color(0xFF60A5FA)),

            _card(context, Icons.gps_fixed, 'GPS', 'Konum & yük', const Color(0xFFA3E635)),
            _card(context, Icons.today, 'Daily Plan', 'Günlük plan', const Color(0xFFA78BFA)),
            _card(context, Icons.view_week, 'Weekly Plan', 'Haftalık plan', const Color(0xFFF97316)),
            _card(context, Icons.calendar_month, 'Monthly Plan', 'Aylık plan', const Color(0xFF38BDF8)),
            _card(context, Icons.favorite, 'Wellness', 'İyi oluş', const Color(0xFFFB7185)),
          ],
        ),
      ),
    );
  }

  Widget _card(
    BuildContext context,
    IconData icon,
    String title,
    String subtitle,
    Color color,
  ) {
    return _PerfCard(
      icon,
      title,
      subtitle,
      color,
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => EmptyFeaturePage(title: title),
          ),
        );
      },
    );
  }
}

class _PerfCard extends StatefulWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  const _PerfCard(
    this.icon,
    this.title,
    this.subtitle,
    this.color, {
    required this.onTap,
  });

  @override
  State<_PerfCard> createState() => _PerfCardState();
}

class _PerfCardState extends State<_PerfCard> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            gradient: _hover
                ? LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      widget.color.withOpacity(0.22),
                      const Color(0xFF020617),
                    ],
                  )
                : const LinearGradient(
                    colors: [
                      Color(0xFF020617),
                      Color(0xFF020617),
                    ],
                  ),
            boxShadow: [
              BoxShadow(
                color: widget.color.withOpacity(_hover ? 0.20 : 0.10),
                blurRadius: _hover ? 14 : 8,
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(widget.icon, color: widget.color, size: 30),
              const SizedBox(height: 8),
              Text(
                widget.title,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 4),
              Text(
                widget.subtitle,
                style: const TextStyle(
                  fontSize: 11,
                  color: Colors.white54,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
