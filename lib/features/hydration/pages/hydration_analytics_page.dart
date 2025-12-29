import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class HydrationAnalyticsPage extends StatefulWidget {
  const HydrationAnalyticsPage({super.key});

  @override
  State<HydrationAnalyticsPage> createState() => _HydrationAnalyticsPageState();
}

class _HydrationAnalyticsPageState extends State<HydrationAnalyticsPage> {
  String _selectedTeam = 'Tüm Takımlar';
  String _selectedAthlete = 'Tümü';
  _Range _range = _Range.daily;

  final List<String> _teamsAdmin = const [
    'Tüm Takımlar',
    'U11', 'U12', 'U13', 'U14', 'U15', 'U16', 'U17', 'U19', 'A Takım'
  ];

  // TODO: Coach için yetkili takımları burada/servisten çek.
  // final List<String> _teamsCoach = ...

  final List<String> _athletes = const ['Tümü', 'Player One', 'Player Two', 'Ahmet Tümay'];

  @override
  Widget build(BuildContext context) {
    // Sayfanın kendi scaffold/sidebar’ını ÇİZMİYORUZ.
    // Sende zaten sol sidebar ana layout’ta var.
    return Scaffold(
      backgroundColor: const Color(0xFF081225),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1280),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(28, 26, 28, 26),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _TopRow(
                    selectedTeam: _selectedTeam,
                    teams: _teamsAdmin,
                    onTeamChanged: (v) => setState(() => _selectedTeam = v),
                    selectedAthlete: _selectedAthlete,
                    athletes: _athletes,
                    onAthleteChanged: (v) => setState(() => _selectedAthlete = v),
                    range: _range,
                    onRangeChanged: (r) => setState(() => _range = r),
                  ),
                  const SizedBox(height: 18),

                  // KPI kartları - ortalı + değer büyük
                  Row(
                    children: const [
                      Expanded(child: _KpiCard(title: 'Ort. Hidrasyon', value: '61%', accent: Color(0xFF28D7FF))),
                      SizedBox(width: 14),
                      Expanded(child: _KpiCard(title: 'Risk Oranı', value: '61%', accent: Color(0xFFFF5A5A))),
                      SizedBox(width: 14),
                      Expanded(child: _KpiCard(title: 'En Kötü Seviye', value: '72', accent: Color(0xFFFFB020))),
                      SizedBox(width: 14),
                      Expanded(child: _KpiCard(title: 'Trend', value: '↑', accent: Color(0xFF61FF7A))),
                    ],
                  ),

                  const SizedBox(height: 18),

                  Expanded(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Sol ana kolon
                        Expanded(
                          flex: 7,
                          child: Column(
                            children: [
                              const _Panel(
                                title: 'Hidrasyon Trend Grafiği',
                                child: _HydrationTrendChart(),
                                height: 300,
                              ),
                              const SizedBox(height: 14),
                              const _AiComment(),
                              const SizedBox(height: 18),

                              // Alt bölüm: Yüksek riskli sporcular (resimli)
                              Expanded(
                                child: _HighRiskAthletesSection(
                                  athletes: [
                                    _RiskAthlete(
                                      name: 'Player One',
                                      riskLabel: 'KRİTİK',
                                      riskColor: Color(0xFFFF4D4D),
                                      boxes: [7, 7, 8, 8],
                                      riskPercent: 48,
                                    ),
                                    _RiskAthlete(
                                      name: 'Player Two',
                                      riskLabel: 'ORTA',
                                      riskColor: Color(0xFFFFB020),
                                      boxes: [5, 6, 6, 6],
                                      riskPercent: 65,
                                    ),
                                    _RiskAthlete(
                                      name: 'Ahmet Tümay',
                                      riskLabel: 'ORTA',
                                      riskColor: Color(0xFFFFB020),
                                      boxes: [5, 6, 6, 5],
                                      riskPercent: 52,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(width: 16),

                        // Sağ kolon (Değer gün + Mini trend)
                        Expanded(
                          flex: 3,
                          child: Column(
                            children: const [
                              _Panel(
                                title: 'Değer Gün',
                                height: 230,
                                child: _DailyValuesPanel(),
                              ),
                              SizedBox(height: 14),
                              _Panel(
                                title: 'Mini Trend',
                                height: 220,
                                child: _MiniTrend(),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

enum _Range { daily, weekly, monthly }

class _TopRow extends StatelessWidget {
  final String selectedTeam;
  final List<String> teams;
  final ValueChanged<String> onTeamChanged;

  final String selectedAthlete;
  final List<String> athletes;
  final ValueChanged<String> onAthleteChanged;

  final _Range range;
  final ValueChanged<_Range> onRangeChanged;

  const _TopRow({
    required this.selectedTeam,
    required this.teams,
    required this.onTeamChanged,
    required this.selectedAthlete,
    required this.athletes,
    required this.onAthleteChanged,
    required this.range,
    required this.onRangeChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _Dropdown(
          value: selectedTeam,
          items: teams,
          onChanged: onTeamChanged,
          width: 210,
        ),
        const SizedBox(width: 12),
        _Dropdown(
          value: selectedAthlete,
          items: athletes,
          onChanged: onAthleteChanged,
          width: 210,
        ),
        const Spacer(),
        _RangeToggle(
          value: range,
          onChanged: onRangeChanged,
        ),
      ],
    );
  }
}

class _Dropdown extends StatelessWidget {
  final String value;
  final List<String> items;
  final ValueChanged<String> onChanged;
  final double width;

  const _Dropdown({
    required this.value,
    required this.items,
    required this.onChanged,
    required this.width,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: const Color(0xFF0B1A33),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withOpacity(.08)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.25),
            blurRadius: 18,
            offset: const Offset(0, 8),
          )
        ],
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          dropdownColor: const Color(0xFF0B1A33),
          iconEnabledColor: Colors.white70,
          style: const TextStyle(color: Colors.white, fontSize: 14),
          items: items.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
          onChanged: (v) {
            if (v != null) onChanged(v);
          },
        ),
      ),
    );
  }
}

class _RangeToggle extends StatelessWidget {
  final _Range value;
  final ValueChanged<_Range> onChanged;
  const _RangeToggle({required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    Widget pill(String text, _Range r) {
      final active = value == r;
      return InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => onChanged(r),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: active ? const Color(0xFF2EA8FF) : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.white.withOpacity(.14)),
          ),
          child: Text(
            text,
            style: TextStyle(
              color: active ? Colors.white : Colors.white70,
              fontWeight: FontWeight.w600,
              fontSize: 13,
            ),
          ),
        ),
      );
    }

    return Row(
      children: [
        pill('Günlük', _Range.daily),
        const SizedBox(width: 10),
        pill('Haftalık', _Range.weekly),
        const SizedBox(width: 10),
        pill('Aylık', _Range.monthly),
      ],
    );
  }
}

class _KpiCard extends StatelessWidget {
  final String title;
  final String value;
  final Color accent;

  const _KpiCard({required this.title, required this.value, required this.accent});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 120,
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
      decoration: BoxDecoration(
        color: const Color(0xFF0B1A33),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(.08)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.35),
            blurRadius: 24,
            offset: const Offset(0, 10),
          )
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(title, style: TextStyle(color: Colors.white.withOpacity(.70), fontSize: 12)),
          const SizedBox(height: 10),
          Text(
            value,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: accent,
              fontSize: 36,
              fontWeight: FontWeight.w800,
              height: 1.0,
            ),
          ),
        ],
      ),
    );
  }
}

class _Panel extends StatelessWidget {
  final String title;
  final Widget child;
  final double height;

  const _Panel({required this.title, required this.child, required this.height});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
      decoration: BoxDecoration(
        color: const Color(0xFF0B1A33),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withOpacity(.08)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.35),
            blurRadius: 24,
            offset: const Offset(0, 10),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
          const SizedBox(height: 12),
          Expanded(child: child),
        ],
      ),
    );
  }
}

class _AiComment extends StatelessWidget {
  const _AiComment();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
      decoration: BoxDecoration(
        color: const Color(0xFF0B1A33),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF2EA8FF).withOpacity(.25)),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF2EA8FF).withOpacity(.12),
            blurRadius: 24,
            offset: const Offset(0, 10),
          )
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(.06),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.white.withOpacity(.10)),
            ),
            child: const Icon(Icons.auto_awesome, color: Color(0xFF2EA8FF)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'AI Yorum: Son 7 günde idrar rengi koyulaşmış; risk oranında artış tespit edildi. Antrenman günlerinde sıvı alımı artırılmalı.',
              style: TextStyle(color: Colors.white.withOpacity(.85), height: 1.35),
            ),
          ),
        ],
      ),
    );
  }
}

class _HydrationTrendChart extends StatelessWidget {
  const _HydrationTrendChart();

  @override
  Widget build(BuildContext context) {
    // Not: Renkleri fl_chart'a özel belirtmeden (default) çiziyoruz.
    // İstersen bir sonraki adımda gradient line/area ekleriz.
    return LineChart(
      LineChartData(
        minY: 0,
        maxY: 100,
        gridData: FlGridData(show: false),
        borderData: FlBorderData(show: false),
        titlesData: FlTitlesData(
          leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 28,
              getTitlesWidget: (value, meta) {
                const days = ['Pt', 'Sa', 'Çr', 'Pr', 'Cu', 'Ct', 'Pz'];
                final i = value.toInt();
                if (i < 0 || i >= days.length) return const SizedBox.shrink();
                return Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(days[i], style: TextStyle(color: Colors.white.withOpacity(.65), fontSize: 12)),
                );
              },
            ),
          ),
        ),
        lineBarsData: [
          LineChartBarData(
            isCurved: true,
            barWidth: 4,
            dotData: FlDotData(show: true),
            belowBarData: BarAreaData(show: true),
            spots: const [
              FlSpot(0, 32),
              FlSpot(1, 44),
              FlSpot(2, 58),
              FlSpot(3, 54),
              FlSpot(4, 63),
              FlSpot(5, 78),
              FlSpot(6, 70),
            ],
          ),
        ],
      ),
    );
  }
}

class _MiniTrend extends StatelessWidget {
  const _MiniTrend();

  @override
  Widget build(BuildContext context) {
    return LineChart(
      LineChartData(
        minY: 0,
        maxY: 100,
        gridData: FlGridData(show: false),
        borderData: FlBorderData(show: false),
        titlesData: FlTitlesData(
          leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
        ),
        lineBarsData: [
          LineChartBarData(
            isCurved: true,
            barWidth: 3,
            dotData: FlDotData(show: false),
            belowBarData: BarAreaData(show: true),
            spots: const [
              FlSpot(0, 40),
              FlSpot(1, 52),
              FlSpot(2, 49),
              FlSpot(3, 62),
              FlSpot(4, 70),
              FlSpot(5, 58),
            ],
          ),
        ],
      ),
    );
  }
}

class _DailyValuesPanel extends StatelessWidget {
  const _DailyValuesPanel();

  @override
  Widget build(BuildContext context) {
    final rows = const [
      ('Pt', '7 • 7 • 8 • 8', '88%', 'KRİTİK', Color(0xFFFF4D4D)),
      ('Sa', '5 • 6 • 6 • 6', '60%', 'ORTA', Color(0xFFFFB020)),
      ('Çr', '6 • 6 • 6 • 6', '65%', 'ORTA', Color(0xFFFFB020)),
      ('Pr', '5 • 6 • 6 • 6', '65%', 'ORTA', Color(0xFFFFB020)),
    ];

    return Column(
      children: [
        Row(
          children: [
            Expanded(child: Text('Gün', style: TextStyle(color: Colors.white.withOpacity(.6), fontSize: 12))),
            Expanded(flex: 2, child: Text('İdrar Rengi', style: TextStyle(color: Colors.white.withOpacity(.6), fontSize: 12))),
            Expanded(child: Text('Risk', style: TextStyle(color: Colors.white.withOpacity(.6), fontSize: 12))),
            const SizedBox(width: 8),
          ],
        ),
        const SizedBox(height: 10),
        Expanded(
          child: ListView.separated(
            itemCount: rows.length,
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemBuilder: (context, i) {
              final r = rows[i];
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(.04),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.white.withOpacity(.08)),
                ),
                child: Row(
                  children: [
                    Expanded(child: Text(r.$1, style: const TextStyle(color: Colors.white))),
                    Expanded(flex: 2, child: Text(r.$2, style: TextStyle(color: Colors.white.withOpacity(.8)))),
                    Expanded(child: Text(r.$3, style: TextStyle(color: Colors.white.withOpacity(.9)))),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: r.$5.withOpacity(.12),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: r.$5.withOpacity(.35)),
                      ),
                      child: Text(r.$4, style: TextStyle(color: r.$5, fontWeight: FontWeight.w700, fontSize: 12)),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _RiskAthlete {
  final String name;
  final String riskLabel;
  final Color riskColor;
  final List<int> boxes;
  final int riskPercent;

  const _RiskAthlete({
    required this.name,
    required this.riskLabel,
    required this.riskColor,
    required this.boxes,
    required this.riskPercent,
  });
}

class _HighRiskAthletesSection extends StatelessWidget {
  final List<_RiskAthlete> athletes;
  const _HighRiskAthletesSection({required this.athletes});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
      decoration: BoxDecoration(
        color: const Color(0xFF0B1A33),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withOpacity(.08)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.35),
            blurRadius: 24,
            offset: const Offset(0, 10),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Yüksek Riskli Sporcular', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 16)),
          const SizedBox(height: 12),
          Expanded(
            child: ListView.separated(
              itemCount: athletes.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (context, i) {
                final a = athletes[i];
                return _RiskAthleteRow(a: a, index: i + 1);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _RiskAthleteRow extends StatelessWidget {
  final _RiskAthlete a;
  final int index;
  const _RiskAthleteRow({required this.a, required this.index});

  @override
  Widget build(BuildContext context) {
    Widget box(int v) {
      return Container(
        width: 28,
        height: 22,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(.06),
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: Colors.white.withOpacity(.10)),
        ),
        child: Text('$v', style: TextStyle(color: Colors.white.withOpacity(.85), fontSize: 12, fontWeight: FontWeight.w700)),
      );
    }

    return Container(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(.04),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white.withOpacity(.08)),
      ),
      child: Row(
        children: [
          Text('$index', style: TextStyle(color: Colors.white.withOpacity(.75), fontWeight: FontWeight.w800)),
          const SizedBox(width: 10),
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(.08),
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white.withOpacity(.12)),
            ),
            child: const Icon(Icons.person, color: Colors.white70),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(a.name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
                const SizedBox(height: 8),
                Row(
                  children: [
                    ...a.boxes.map((v) => Padding(padding: const EdgeInsets.only(right: 6), child: box(v))),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: a.riskColor.withOpacity(.18),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: a.riskColor.withOpacity(.35)),
                      ),
                      child: Text('${a.riskPercent}%', style: TextStyle(color: a.riskColor, fontWeight: FontWeight.w800)),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: a.riskColor.withOpacity(.10),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: a.riskColor.withOpacity(.35)),
            ),
            child: Text(a.riskLabel, style: TextStyle(color: a.riskColor, fontWeight: FontWeight.w900)),
          ),
        ],
      ),
    );
  }
}
