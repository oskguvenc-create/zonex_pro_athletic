import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

import '../models/hydration_risk_item.dart';
import '../services/hydration_risk_service.dart';
import '../widgets/hydration_risk_list.dart';

enum HydrationTimeRange { daily, weekly, monthly }

const String _font = 'Inter';

class HydrationAnalyticsPage extends StatefulWidget {
  const HydrationAnalyticsPage({super.key});

  @override
  State<HydrationAnalyticsPage> createState() => _HydrationAnalyticsPageState();
}

class _HydrationAnalyticsPageState extends State<HydrationAnalyticsPage> {
  HydrationTimeRange _range = HydrationTimeRange.weekly;

  String _selectedTeamId = 'all';
  String _selectedAthleteId = 'all';

  final Map<String, String> _teams = const {
    'all': 'Tümü',
    'team_u21': 'U21 Takýmý',
    'team_a': 'Takým A',
    'team_b': 'Takým B',
  };

  final Map<String, String> _athletes = const {
    'all': 'Tümü',
    'athlete_1': 'Player One',
    'athlete_2': 'Player Two',
    'athlete_3': 'Ahmet Tümay',
  };

  @override
  Widget build(BuildContext context) {
    final data = _mockSeries();
    final risk = data.map((e) => e.riskPercent).toList();
    final urine = data.map((e) => e.urineColor).toList();

    return Scaffold(
      backgroundColor: const Color(0xFF0A1020),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A1020),
        elevation: 0,
        title: const Text(
          'Hidrasyon Analitiði',
          style: TextStyle(fontFamily: _font, fontWeight: FontWeight.w700),
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment.topLeft,
            radius: 1.4,
            colors: [
              Color(0xFF132A55),
              Color(0xFF0A1020),
            ],
          ),
        ),
        child: LayoutBuilder(
          builder: (context, c) {
            final isWide = c.maxWidth >= 1100;

            final main = Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildFiltersRow(),
                const SizedBox(height: 16),

                _buildKpiRow(risk),
                const SizedBox(height: 16),

                _buildMainChartCard(data),
                const SizedBox(height: 16),

                _buildAiCard(risk, urine),
                const SizedBox(height: 16),

                _sectionTitle('Yüksek Riskli Sporcular'),
                const SizedBox(height: 10),

                _buildHighRiskGrid(),
                const SizedBox(height: 16),

                _sectionTitle('Detay Risk Listesi'),
                const SizedBox(height: 10),

                Expanded(child: _buildRiskList()),
              ],
            );

            final side = Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildDailySummaryTable(data),
                const SizedBox(height: 16),
                _buildMiniChartCard(data),
              ],
            );

            return Padding(
              padding: const EdgeInsets.all(16),
              child: isWide
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(flex: 7, child: main),
                        const SizedBox(width: 16),
                        Expanded(flex: 3, child: side),
                      ],
                    )
                  : Column(
                      children: [
                        Expanded(child: main),
                        const SizedBox(height: 16),
                        side,
                      ],
                    ),
            );
          },
        ),
      ),
    );
  }

  // ¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦ FILTERS ¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦

  Widget _buildFiltersRow() {
    return Row(
      children: [
        _FilterDropdown(
          label: 'Takým',
          value: _selectedTeamId,
          items: _teams,
          onChanged: (v) => setState(() => _selectedTeamId = v),
        ),
        const SizedBox(width: 12),
        _FilterDropdown(
          label: 'Sporcu',
          value: _selectedAthleteId,
          items: _athletes,
          onChanged: (v) => setState(() => _selectedAthleteId = v),
        ),
        const SizedBox(width: 12),

        _TimeRangePills(
          value: _range,
          onChanged: (v) => setState(() => _range = v),
        ),

        const Spacer(),

        _IconChip(
          icon: Icons.search,
          text: 'Ara',
          onTap: () {},
        ),
      ],
    );
  }

  // ¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦ KPI ¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦

  Widget _buildKpiRow(List<double> risk) {
    final avg = (risk.reduce((a, b) => a + b) / risk.length);
    final worst = risk.reduce(math.max);
    final diff = risk.last - risk.first;

    final trendIcon = diff > 3
        ? Icons.trending_up
        : diff < -3
            ? Icons.trending_down
            : Icons.trending_flat;

    final trendColor = diff > 3
        ? const Color(0xFFFF4D4D)
        : diff < -3
            ? const Color(0xFF40FF7A)
            : const Color(0xFFB0B7C3);

    return Row(
      children: [
        Expanded(
          child: _KpiCard(
            title: 'Ort. Hidratasyon',
            value: '%',
            accent: const Color(0xFF25D0FF),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _KpiCard(
            title: 'Risk Oraný',
            value: '%',
            accent: avg >= 70 ? const Color(0xFFFF3B3B) : const Color(0xFFFFB020),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _KpiCard(
            title: 'En Kötü Seviye',
            value: worst.round().toString(),
            accent: const Color(0xFFFF8A3D),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _KpiCard(
            title: 'Trend',
            value: '',
            accent: trendColor,
            trailing: Icon(trendIcon, color: trendColor, size: 22),
          ),
        ),
      ],
    );
  }

  // ¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦ MAIN CHART ¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦

  Widget _buildMainChartCard(List<_HydrationPoint> data) {
    return _GlassCard(
      padding: const EdgeInsets.all(16),
      child: SizedBox(
        height: 320,
        child: Stack(
          children: [
            Positioned.fill(
              child: Opacity(
                opacity: 0.14,
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    gradient: const LinearGradient(
                      colors: [Color(0xFF2DFF70), Color(0xFFFFC24D), Color(0xFFFF3B3B)],
                    ),
                  ),
                ),
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Hidrasyon Trend Grafiði',
                  style: TextStyle(
                    fontFamily: _font,
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 12),
                Expanded(child: _TrendChart(data: data)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦ AI CARD ¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦

  Widget _buildAiCard(List<double> risk, List<int> urine) {
    final delta = (risk.last - risk.first).round();
    final rising = delta >= 8;

    final last3 = urine.length >= 3 ? urine.sublist(urine.length - 3) : urine;
    final avgUrine = last3.isEmpty ? 0 : (last3.reduce((a, b) => a + b) / last3.length);

    final advice = rising
        ? 'Son günlerde idrar rengi koyulaþmýþ; risk oranýnda ~% artýþ tespit edildi.\nAntrenman günlerinde sývý alýmý artýrýlmalýdýr.'
        : 'Ýdrar rengi verileri genel olarak stabil. Düzenli su alýmý sürdürülmeli.\nSon 3 gün ortalamasý: ';

    return _GlassCard(
      padding: const EdgeInsets.all(16),
      glow: true,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              color: Colors.white.withOpacity(0.08),
              border: Border.all(color: Colors.white.withOpacity(0.10)),
            ),
            child: const Icon(Icons.auto_awesome, color: Color(0xFF7FDBFF)),
          ),
          const SizedBox(width: 12),
          const Text(
            'AI Yorum: ',
            style: TextStyle(
              fontFamily: _font,
              color: Color(0xFF7FDBFF),
              fontWeight: FontWeight.w700,
            ),
          ),
          Expanded(
            child: Text(
              advice,
              style: const TextStyle(
                fontFamily: _font,
                color: Colors.white,
                height: 1.35,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦ HIGH RISK GRID ¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦

  Widget _buildHighRiskGrid() {
    final items = <_HighRiskAthlete>[
      _HighRiskAthlete(
        name: 'Player One',
        last3: const [7, 7, 8],
      ),
      _HighRiskAthlete(
        name: 'Player Two',
        last3: const [5, 6, 6],
      ),
      _HighRiskAthlete(
        name: 'Ahmet Tümay',
        last3: const [6, 6, 7],
      ),
    ];

    return LayoutBuilder(
      builder: (context, c) {
        final cols = c.maxWidth >= 950 ? 2 : 1;
        return GridView.count(
          crossAxisCount: cols,
          shrinkWrap: true,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: cols == 2 ? 3.0 : 3.4,
          physics: const NeverScrollableScrollPhysics(),
          children: items.map(_highRiskCard).toList(),
        );
      },
    );
  }

  Widget _highRiskCard(_HighRiskAthlete a) {
    final risk = _urineToRisk((a.last3.reduce(math.max)));
    final label = risk >= 85
        ? 'KRÝTÝK'
        : risk >= 70
            ? 'YÜKSEK'
            : 'ORTA';

    final accent = risk >= 85
        ? const Color(0xFFFF3B3B)
        : risk >= 70
            ? const Color(0xFFFF8A3D)
            : const Color(0xFFFFC24D);

    return _GlassCard(
      padding: const EdgeInsets.all(14),
      child: Row(
        children: [
          CircleAvatar(
            radius: 22,
            backgroundColor: Colors.white.withOpacity(0.10),
            child: const Icon(Icons.person, color: Colors.white),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  a.name,
                  style: const TextStyle(
                    fontFamily: _font,
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    ...a.last3.map((v) => _MiniPill(text: '', color: _urineColorToChip(v))).toList(),
                    const SizedBox(width: 10),
                    _MiniPill(text: '%', color: accent),
                  ],
                )
              ],
            ),
          ),
          const SizedBox(width: 12),
          _StatusPill(text: label, color: accent),
        ],
      ),
    );
  }

  // ¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦ RIGHT PANEL ¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦

  Widget _buildDailySummaryTable(List<_HydrationPoint> data) {
    return _GlassCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Text(
                'Deðer Gün',
                style: TextStyle(
                  fontFamily: _font,
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Spacer(),
              Icon(Icons.access_time, color: Color(0xFFB8C3D6), size: 18),
            ],
          ),
          const SizedBox(height: 12),
          _tableHeader(),
          const SizedBox(height: 8),
          ...data.take(math.min(6, data.length)).map(_tableRow),
        ],
      ),
    );
  }

  Widget _tableHeader() {
    const style = TextStyle(fontFamily: _font, color: Color(0xFFB8C3D6), fontSize: 12);
    return Row(
      children: const [
        SizedBox(width: 38, child: Text('Gün', style: style)),
        Expanded(child: Text('Ýdrar Rengi', style: style)),
        SizedBox(width: 58, child: Text('Risk', style: style)),
        SizedBox(width: 76, child: Text('Durum', style: style)),
      ],
    );
  }

  Widget _tableRow(_HydrationPoint p) {
    final label = _riskLabel(p.riskPercent);
    final color = _riskColor(p.riskPercent);
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          SizedBox(
            width: 38,
            child: Text(
              p.dayLabel,
              style: const TextStyle(fontFamily: _font, color: Colors.white),
            ),
          ),
          Expanded(
            child: Row(
              children: [
                _MiniPill(text: '', color: _urineColorToChip(p.urineColor)),
                const SizedBox(width: 8),
                Text(
                  p.dateLabel,
                  style: TextStyle(fontFamily: _font, color: Colors.white.withOpacity(0.80)),
                ),
              ],
            ),
          ),
          SizedBox(
            width: 58,
            child: Text(
              '%',
              style: TextStyle(fontFamily: _font, color: color, fontWeight: FontWeight.w800),
              textAlign: TextAlign.right,
            ),
          ),
          const SizedBox(width: 10),
          SizedBox(width: 76, child: _StatusPill(text: label, color: color)),
        ],
      ),
    );
  }

  Widget _buildMiniChartCard(List<_HydrationPoint> data) {
    final mini = data.map((e) => e.riskPercent).toList();
    return _GlassCard(
      padding: const EdgeInsets.all(16),
      child: SizedBox(
        height: 190,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Mini Trend',
              style: TextStyle(fontFamily: _font, color: Colors.white, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: LineChart(
                LineChartData(
                  titlesData: FlTitlesData(show: false),
                  borderData: FlBorderData(show: false),
                  gridData: FlGridData(show: false),
                  lineTouchData: LineTouchData(enabled: false),
                  lineBarsData: [
                    LineChartBarData(
                      spots: List.generate(mini.length, (i) => FlSpot(i.toDouble(), mini[i])),
                      isCurved: true,
                      color: const Color(0xFF43B9FF),
                      barWidth: 3,
                      dotData: FlDotData(show: false),
                      belowBarData: BarAreaData(
                        show: true,
                        color: const Color(0xFF43B9FF).withOpacity(0.12),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦ RISK LIST (EXISTING WIDGET) ¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦

  Widget _buildRiskList() {
    return FutureBuilder<List<HydrationRiskItem>>(
      future: HydrationRiskService.load(
        athleteIds: _selectedAthleteId == 'all'
            ? const ['athlete_1', 'athlete_2', 'athlete_3']
            : [_selectedAthleteId],
        from: _fromDate(),
      ),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        return HydrationRiskList(items: snapshot.data!);
      },
    );
  }

  // ¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦ MOCK + UTILS ¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦

  DateTime _fromDate() {
    switch (_range) {
      case HydrationTimeRange.daily:
        return DateTime.now().subtract(const Duration(days: 1));
      case HydrationTimeRange.weekly:
        return DateTime.now().subtract(const Duration(days: 7));
      case HydrationTimeRange.monthly:
        return DateTime.now().subtract(const Duration(days: 30));
    }
  }

  List<_HydrationPoint> _mockSeries() {
    // NOTE: mock data -> later Firestore hydration_logs + urineColor
    // Mapping: urineColor (1–8) => risk 0–100
    // dayLabel: Pt Sa Çr Pr Cu Ct Pz (weekly)
    switch (_range) {
      case HydrationTimeRange.daily:
        return [
          _HydrationPoint('Bugün', '7 Mar', 6),
          _HydrationPoint('Dün', '6 Mar', 7),
          _HydrationPoint('Önce', '5 Mar', 6),
          _HydrationPoint('Önce', '4 Mar', 5),
        ].map(_withRisk).toList();

      case HydrationTimeRange.weekly:
        return [
          _HydrationPoint('Pt', '1 Mar', 4),
          _HydrationPoint('Sa', '2 Mar', 5),
          _HydrationPoint('Çr', '3 Mar', 6),
          _HydrationPoint('Pr', '4 Mar', 6),
          _HydrationPoint('Cu', '5 Mar', 7),
          _HydrationPoint('Ct', '6 Mar', 7),
          _HydrationPoint('Pz', '7 Mar', 6),
        ].map(_withRisk).toList();

      case HydrationTimeRange.monthly:
        return [
          _HydrationPoint('1H', 'Hafta 1', 4),
          _HydrationPoint('2H', 'Hafta 2', 5),
          _HydrationPoint('3H', 'Hafta 3', 6),
          _HydrationPoint('4H', 'Hafta 4', 7),
        ].map(_withRisk).toList();
    }
  }

  _HydrationPoint _withRisk(_HydrationPoint p) =>
      p.copyWith(riskPercent: _urineToRisk(p.urineColor));

  double _urineToRisk(int u) => (u.clamp(1, 8) * 12.5);

  String _riskLabel(double risk) {
    if (risk >= 85) return 'KRÝTÝK';
    if (risk >= 70) return 'YÜKSEK';
    if (risk >= 55) return 'ORTA';
    return 'ÝYÝ';
  }

  Color _riskColor(double risk) {
    if (risk >= 85) return const Color(0xFFFF3B3B);
    if (risk >= 70) return const Color(0xFFFF8A3D);
    if (risk >= 55) return const Color(0xFFFFC24D);
    return const Color(0xFF2DFF70);
  }

  Color _urineColorToChip(int urine) {
    if (urine >= 8) return const Color(0xFFFF3B3B);
    if (urine >= 7) return const Color(0xFFFF6A3D);
    if (urine >= 6) return const Color(0xFFFFB020);
    if (urine >= 5) return const Color(0xFFFFD24D);
    if (urine >= 3) return const Color(0xFFB7FF5A);
    return const Color(0xFF2DFF70);
  }

  Widget _sectionTitle(String text) => Text(
        text,
        style: const TextStyle(
          fontFamily: _font,
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.w800,
        ),
      );
}

// ¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦ CHART WIDGET ¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦

class _TrendChart extends StatelessWidget {
  final List<_HydrationPoint> data;

  const _TrendChart({required this.data});

  @override
  Widget build(BuildContext context) {
    final spots = List.generate(
      data.length,
      (i) => FlSpot(i.toDouble(), data[i].riskPercent),
    );

    return LineChart(
      LineChartData(
        minY: 0,
        maxY: 100,
        gridData: FlGridData(
          show: true,
          drawVerticalLine: false,
          getDrawingHorizontalLine: (v) => FlLine(
            color: Colors.white.withOpacity(0.05),
            strokeWidth: 1,
          ),
        ),
        titlesData: FlTitlesData(
          topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              interval: 25,
              reservedSize: 34,
              getTitlesWidget: (v, meta) => Text(
                v.toInt().toString(),
                style: const TextStyle(
                  fontFamily: _font,
                  color: Color(0xFFB8C3D6),
                  fontSize: 11,
                ),
              ),
            ),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              interval: 1,
              getTitlesWidget: (v, meta) {
                final i = v.toInt();
                if (i < 0 || i >= data.length) return const SizedBox.shrink();
                return Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    data[i].dayLabel,
                    style: const TextStyle(
                      fontFamily: _font,
                      color: Colors.white,
                      fontSize: 12,
                    ),
                  ),
                );
              },
            ),
          ),
        ),
        borderData: FlBorderData(show: false),
        lineTouchData: LineTouchData(
          handleBuiltInTouches: true,
          touchTooltipData: LineTouchTooltipData(
            tooltipBgColor: const Color(0xFF0B1226).withOpacity(0.95),
            getTooltipItems: (touched) {
              return touched.map((t) {
                final i = t.spotIndex;
                final p = data[i];
                final label = _riskLabel(p.riskPercent);
                return LineTooltipItem(
                  '\nÝdrar Rengi: \nRisk: %  ()',
                  const TextStyle(
                    fontFamily: _font,
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    height: 1.3,
                  ),
                );
              }).toList();
            },
          ),
        ),
        lineBarsData: [
          LineChartBarData(
            spots: spots,
            isCurved: true,
            barWidth: 4,
            dotData: FlDotData(
              show: true,
              getDotPainter: (spot, percent, bar, index) {
                final c = _riskColor(spot.y);
                return FlDotCirclePainter(
                  radius: 4,
                  color: c,
                  strokeColor: Colors.black.withOpacity(0.25),
                  strokeWidth: 2,
                );
              },
            ),
            gradient: const LinearGradient(
              colors: [Color(0xFF2DFF70), Color(0xFFFFC24D), Color(0xFFFF3B3B)],
            ),
            belowBarData: BarAreaData(
              show: true,
              gradient: LinearGradient(
                colors: [
                  const Color(0xFFFF3B3B).withOpacity(0.22),
                  Colors.transparent,
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
        ],
      ),
    );
  }

  static String _riskLabel(double risk) {
    if (risk >= 85) return 'KRÝTÝK';
    if (risk >= 70) return 'YÜKSEK';
    if (risk >= 55) return 'ORTA';
    return 'ÝYÝ';
  }

  static Color _riskColor(double risk) {
    if (risk >= 85) return const Color(0xFFFF3B3B);
    if (risk >= 70) return const Color(0xFFFF8A3D);
    if (risk >= 55) return const Color(0xFFFFC24D);
    return const Color(0xFF2DFF70);
  }
}

// ¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦ UI BUILDING BLOCKS ¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦

class _GlassCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;
  final bool glow;

  const _GlassCard({
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.glow = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Colors.white.withOpacity(0.06),
        border: Border.all(color: Colors.white.withOpacity(0.10)),
        boxShadow: [
          if (glow)
            BoxShadow(
              color: const Color(0xFF3AA6FF).withOpacity(0.25),
              blurRadius: 26,
              spreadRadius: 2,
            ),
          BoxShadow(
            color: Colors.black.withOpacity(0.35),
            blurRadius: 18,
            spreadRadius: 1,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: child,
    );
  }
}

class _KpiCard extends StatelessWidget {
  final String title;
  final String value;
  final Color accent;
  final Widget? trailing;

  const _KpiCard({
    required this.title,
    required this.value,
    required this.accent,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return _GlassCard(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontFamily: _font,
                    color: Color(0xFFB8C3D6),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  value.isEmpty ? '%' : value,
                  style: TextStyle(
                    fontFamily: _font,
                    color: accent,
                    fontSize: 34,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
          if (trailing != null) trailing!,
        ],
      ),
    );
  }
}

class _FilterDropdown extends StatelessWidget {
  final String label;
  final String value;
  final Map<String, String> items;
  final ValueChanged<String> onChanged;

  const _FilterDropdown({
    required this.label,
    required this.value,
    required this.items,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return _GlassCard(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Row(
        children: [
          Text(
            items[value] ?? label,
            style: const TextStyle(fontFamily: _font, color: Colors.white),
          ),
          const SizedBox(width: 6),
          DropdownButton<String>(
            value: value,
            underline: const SizedBox.shrink(),
            dropdownColor: const Color(0xFF0B1226),
            iconEnabledColor: const Color(0xFFB8C3D6),
            items: items.entries
                .map(
                  (e) => DropdownMenuItem(
                    value: e.key,
                    child: Text(e.value,
                        style: const TextStyle(fontFamily: _font, color: Colors.white)),
                  ),
                )
                .toList(),
            onChanged: (v) {
              if (v != null) onChanged(v);
            },
          ),
        ],
      ),
    );
  }
}

class _TimeRangePills extends StatelessWidget {
  final HydrationTimeRange value;
  final ValueChanged<HydrationTimeRange> onChanged;

  const _TimeRangePills({required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    Widget pill(String text, HydrationTimeRange v) {
      final selected = value == v;
      return InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () => onChanged(v),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            color: selected ? const Color(0xFF1F6FFF) : Colors.white.withOpacity(0.06),
            border: Border.all(color: Colors.white.withOpacity(selected ? 0.16 : 0.10)),
          ),
          child: Text(
            text,
            style: TextStyle(
              fontFamily: _font,
              color: selected ? Colors.white : const Color(0xFFB8C3D6),
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      );
    }

    return Row(
      children: [
        pill('Günlük', HydrationTimeRange.daily),
        const SizedBox(width: 8),
        pill('Haftalýk', HydrationTimeRange.weekly),
        const SizedBox(width: 8),
        pill('Aylýk', HydrationTimeRange.monthly),
      ],
    );
  }
}

class _IconChip extends StatelessWidget {
  final IconData icon;
  final String text;
  final VoidCallback onTap;

  const _IconChip({required this.icon, required this.text, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: _GlassCard(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Row(
          children: [
            Icon(icon, color: const Color(0xFFB8C3D6), size: 18),
            const SizedBox(width: 8),
            Text(
              text,
              style: const TextStyle(fontFamily: _font, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}

class _MiniPill extends StatelessWidget {
  final String text;
  final Color color;

  const _MiniPill({required this.text, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      margin: const EdgeInsets.only(right: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: color.withOpacity(0.16),
        border: Border.all(color: color.withOpacity(0.35)),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontFamily: _font,
          color: color,
          fontWeight: FontWeight.w800,
          fontSize: 12,
        ),
      ),
    );
  }
}

class _StatusPill extends StatelessWidget {
  final String text;
  final Color color;

  const _StatusPill({required this.text, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: color.withOpacity(0.16),
        border: Border.all(color: color.withOpacity(0.40)),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontFamily: _font,
          color: color,
          fontWeight: FontWeight.w900,
          fontSize: 12,
          letterSpacing: 0.2,
        ),
      ),
    );
  }
}

// ¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦ MODELS ¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦

class _HydrationPoint {
  final String dayLabel;
  final String dateLabel;
  final int urineColor;
  final double riskPercent;

  _HydrationPoint(this.dayLabel, this.dateLabel, this.urineColor, {this.riskPercent = 0});

  _HydrationPoint copyWith({double? riskPercent}) => _HydrationPoint(
        dayLabel,
        dateLabel,
        urineColor,
        riskPercent: riskPercent ?? this.riskPercent,
      );
}

class _HighRiskAthlete {
  final String name;
  final List<int> last3;

  _HighRiskAthlete({required this.name, required this.last3});
}

import '../models/hydration_range.dart';
import '../models/hydration_risk_item.dart';
import '../services/hydration_risk_service.dart';
import '../widgets/hydration_risk_list.dart';

const SizedBox(height: 32),

FutureBuilder<List<HydrationRiskItem>>(
  future: HydrationRiskService.load(
    athleteIds: ['athlete_test_01'],
    from: DateTime.now().subtract(const Duration(days: 7)),
  ),
  builder: (context, snapshot) {
    if (!snapshot.hasData) {
      return const Padding(
        padding: EdgeInsets.all(24),
        child: CircularProgressIndicator(),
      );
    }

    return HydrationRiskList(items: snapshot.data!);
  },
),
