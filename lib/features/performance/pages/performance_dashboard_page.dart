import 'package:flutter/material.dart';
import '../widgets/performance_card.dart';
import '../widgets/performance_top_bar.dart';

class PerformanceDashboardPage extends StatelessWidget {
  const PerformanceDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF020617),
      body: Column(
        children: [
          const PerformanceTopBar(),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: GridView.count(
                crossAxisCount: 5,
                mainAxisSpacing: 20,
                crossAxisSpacing: 20,
                childAspectRatio: 1.6,
                children: const [
                  PerformanceCard(
                    icon: Icons.water_drop,
                    iconColor: Colors.cyan,
                    title: 'Hydration',
                    subtitle: 'Günlük sıvı',
                    route: '/admin/performance/hydration',
                  ),
                  PerformanceCard(
                    icon: Icons.nightlight_round,
                    iconColor: Colors.indigo,
                    title: 'Sleep',
                    subtitle: 'Uyku & kalite',
                    route: '',
                  ),
                  PerformanceCard(
                    icon: Icons.restaurant,
                    iconColor: Colors.orange,
                    title: 'Nutrition',
                    subtitle: 'Beslenme',
                    route: '',
                  ),
                  PerformanceCard(
                    icon: Icons.speed,
                    iconColor: Colors.teal,
                    title: 'RPE',
                    subtitle: 'Algılanan yük',
                    route: '',
                  ),
                  PerformanceCard(
                    icon: Icons.healing,
                    iconColor: Colors.redAccent,
                    title: 'Injury',
                    subtitle: 'Sakatlık',
                    route: '',
                  ),
                  PerformanceCard(
                    icon: Icons.trending_up,
                    iconColor: Colors.purple,
                    title: 'Performance',
                    subtitle: 'Fiziksel veriler',
                    route: '',
                  ),
                  PerformanceCard(
                    icon: Icons.check_circle,
                    iconColor: Colors.green,
                    title: 'Attendance',
                    subtitle: 'Devam / Devamsızlık',
                    route: '',
                  ),
                  PerformanceCard(
                    icon: Icons.assignment,
                    iconColor: Colors.amber,
                    title: 'Tests',
                    subtitle: 'Testler',
                    route: '',
                  ),
                  PerformanceCard(
                    icon: Icons.person,
                    iconColor: Colors.blue,
                    title: 'Players',
                    subtitle: 'Sporcu profili',
                    route: '',
                  ),
                  PerformanceCard(
                    icon: Icons.fitness_center,
                    iconColor: Colors.lightBlue,
                    title: 'Exercise Library',
                    subtitle: 'Egzersiz havuzu',
                    route: '',
                  ),
                  PerformanceCard(
                    icon: Icons.view_week,
                    iconColor: Colors.deepOrange,
                    title: 'Weekly Plan',
                    subtitle: 'Haftalık plan',
                    route: '',
                  ),
                  PerformanceCard(
                    icon: Icons.event,
                    iconColor: Colors.pink,
                    title: 'Season Plan',
                    subtitle: 'Sezon planı',
                    route: '',
                  ),

                  // ✅ YENİ EKLENENLER
                  PerformanceCard(
                    icon: Icons.today,
                    iconColor: Colors.deepPurpleAccent,
                    title: 'Daily Plan',
                    subtitle: 'Günlük plan',
                    route: '',
                  ),
                  PerformanceCard(
                    icon: Icons.gps_fixed,
                    iconColor: Colors.lightGreenAccent,
                    title: 'GPS',
                    subtitle: 'Konum & yük',
                    route: '',
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
