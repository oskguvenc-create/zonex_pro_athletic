import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class HydrationAnalyticsPage extends StatelessWidget {
  const HydrationAnalyticsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B1220),
      body: SafeArea(
        child: Row(
          children: [
            const SizedBox(width: 260), // sidebar sabit
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(32),
                child: Column(
                  children: [
                    _kpiSection(),
                    const SizedBox(height: 32),
                    _hydrationChart(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================= KPI SECTION =================

  Widget _kpiSection() {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1200),
        child: GridView.count(
          crossAxisCount: 4,
          shrinkWrap: true,
          mainAxisSpacing: 20,
          crossAxisSpacing: 20,
          physics: const NeverScrollableScrollPhysics(),
          children: const [
            _KpiCard(title: 'Ort. Hidrasyon', value: '%', color: Colors.cyan),
            _KpiCard(title: 'Risk Oranı', value: '%', color: Colors.red),
            _KpiCard(title: 'En Kötü Seviye', value: '8', color: Colors.orange),
            _KpiCard(title: 'Trend', value: '↑', color: Colors.green),
          ],
        ),
      ),
    );
  }

  // ================= CHART =================

  Widget _hydrationChart() {
    return Container(
      height: 320,
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: const Color(0xFF111827),
      ),
      child: LineChart(
        LineChartData(
          gridData: FlGridData(show: false),
          titlesData: FlTitlesData(
            leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
            topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
            rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, _) {
                  const days = ['Pt', 'Sa', 'Çr', 'Pr', 'Cu', 'Ct', 'Pz'];
                  return Text(
                    days[value.toInt()],
                    style: const TextStyle(color: Colors.grey),
                  );
                },
              ),
            ),
          ),
          borderData: FlBorderData(show: false),
          lineBarsData: [
            LineChartBarData(
              spots: const [
                FlSpot(0, 30),
                FlSpot(1, 45),
                FlSpot(2, 60),
                FlSpot(3, 55),
                FlSpot(4, 70),
                FlSpot(5, 85),
                FlSpot(6, 75),
              ],
              isCurved: true,
              barWidth: 4,
              gradient: const LinearGradient(
                colors: [Colors.green, Colors.orange, Colors.red],
              ),
              dotData: FlDotData(show: true),
              belowBarData: BarAreaData(
                show: true,
                gradient: LinearGradient(
                  colors: [
                    Colors.red.withOpacity(0.25),
                    Colors.transparent,
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ================= KPI CARD =================

class _KpiCard extends StatelessWidget {
  final String title;
  final String value;
  final Color color;

  const _KpiCard({
    required this.title,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF111827),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title,
            style: const TextStyle(color: Colors.grey, fontSize: 14),
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 36,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

// ================= HIGH RISK ATHLETES SECTION =================

class HighRiskAthletesSection extends StatefulWidget {
  const HighRiskAthletesSection({super.key});

  @override
  State<HighRiskAthletesSection> createState() => _HighRiskAthletesSectionState();
}

class _HighRiskAthletesSectionState extends State<HighRiskAthletesSection> {
  String selectedAthlete = 'Player One';

  final athletes = [
    {
      'name': 'Player One',
      'risk': 88,
      'level': 'KRİTİK',
      'colors': [7, 7, 8, 8],
    },
    {
      'name': 'Player Two',
      'risk': 65,
      'level': 'ORTA',
      'colors': [5, 6, 6],
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: _athleteList()),
        const SizedBox(width: 24),
        Expanded(child: _athleteTrend()),
                  const SizedBox(height: 32),
            const HighRiskAthletesSection(),
],
    );
  }

  Widget _athleteList() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Yüksek Riskli Sporcular',
          style: TextStyle(color: Colors.white, fontSize: 18),
        ),
        const SizedBox(height: 16),
        ...athletes.map((a) => _athleteCard(a)).toList(),
                  const SizedBox(height: 32),
            const HighRiskAthletesSection(),
],
    );
  }

  Widget _athleteCard(Map<String, dynamic> athlete) {
    final isActive = athlete['name'] == selectedAthlete;
    final color = athlete['level'] == 'KRİTİK' ? Colors.red : Colors.orange;

    return GestureDetector(
      onTap: () => setState(() => selectedAthlete = athlete['name']),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: const Color(0xFF111827),
          borderRadius: BorderRadius.circular(16),
          border: isActive
              ? Border.all(color: color, width: 2)
              : null,
        ),
        child: Row(
          children: [
            const CircleAvatar(radius: 24),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    athlete['name'],
                    style: const TextStyle(color: Colors.white),
                  ),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 6,
                    children: athlete['colors']
                        .map<Widget>((c) => _urineChip(c))
                        .toList(),
                  ),
                ],
              ),
            ),
            Column(
              children: [
                Text(
                  '%',
                  style: TextStyle(
                    color: color,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    athlete['level'],
                    style: TextStyle(color: color, fontSize: 12),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _urineChip(int value) {
    Color c;
    if (value <= 3) {
      c = Colors.green;
    } else if (value <= 6) {
      c = Colors.orange;
    } else {
      c = Colors.red;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: c.withOpacity(0.15),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        value.toString(),
        style: TextStyle(color: c, fontSize: 12),
      ),
    );
  }

  Widget _athleteTrend() {
    return Container(
      height: 260,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF111827),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            ' – Trend',
            style: const TextStyle(color: Colors.white),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: LineChart(
              LineChartData(
                gridData: FlGridData(show: false),
                titlesData: FlTitlesData(show: false),
                borderData: FlBorderData(show: false),
                lineBarsData: [
                  LineChartBarData(
                    spots: const [
                      FlSpot(0, 30),
                      FlSpot(1, 45),
                      FlSpot(2, 60),
                      FlSpot(3, 75),
                      FlSpot(4, 88),
                    ],
                    isCurved: true,
                    barWidth: 3,
                    color: Colors.orange,
                    dotData: FlDotData(show: true),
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

