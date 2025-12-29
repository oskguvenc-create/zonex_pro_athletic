import 'dart:math';
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class HydrationAnalyticsPage extends StatefulWidget {
  /// Admin: tüm takımlar/sporcular.
  /// Coach: allowedTeamIds vererek filtreleyebilirsin.
  const HydrationAnalyticsPage({
    super.key,
    this.roleLabel = 'Admin',
    this.allowedTeamIds,
  });

  final String roleLabel;
  final List<String>? allowedTeamIds;

  @override
  State<HydrationAnalyticsPage> createState() => _HydrationAnalyticsPageState();
}

class _HydrationAnalyticsPageState extends State<HydrationAnalyticsPage> {
  _Range _range = _Range.daily;

  String _selectedTeamId = 'all';
  String _selectedAthleteId = 'all';

  late final _MockScope _scope = _MockScope.build();

  @override
  Widget build(BuildContext context) {
    final teams = _availableTeams();
    final effectiveTeamId = _selectedTeamId == 'all' ? teams.first.id : _selectedTeamId;

    final athletesForTeam = _scope.athletesForTeam(effectiveTeamId);
    final athleteItems = <_Athlete>[
      const _Athlete(id: 'all', name: 'Tümü', avatarSeed: 0),
      ...athletesForTeam,
    ];

    if (_selectedTeamId != 'all' && teams.where((t) => t.id == _selectedTeamId).isEmpty) {
      _selectedTeamId = 'all';
    }

    if (_selectedAthleteId != 'all' &&
        athletesForTeam.where((a) => a.id == _selectedAthleteId).isEmpty) {
      _selectedAthleteId = 'all';
    }

    final chartSpots = _buildSpots(
      range: _range,
      teamId: effectiveTeamId,
      athleteId: _selectedAthleteId,
    );

    final kpi = _buildKpi(
      athleteIds: _selectedAthleteId == 'all'
          ? athletesForTeam.map((e) => e.id).toList()
          : <String>[_selectedAthleteId],
      range: _range,
      teamId: effectiveTeamId,
    );

    final riskItems = _buildRiskList(teamId: effectiveTeamId);

    return Scaffold(
      backgroundColor: const Color(0xFF0B0F14),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF0B0F14), Color(0xFF0D1220), Color(0xFF0B0F14)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, c) {
              final isWide = c.maxWidth >= 1100;
              final pad = EdgeInsets.fromLTRB(18, 16, 18, isWide ? 18 : 24);

              return SingleChildScrollView(
                padding: pad,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 720),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _Header(
                        roleLabel: widget.roleLabel,
                        subtitle: 'KPI → Trend → Risk • Test verisi ile çalışıyor',
                      ),
                      const SizedBox(height: 14),

                      _HeaderFilters(
                        teams: teams,
                        selectedTeamId: _selectedTeamId,
                        onTeamChanged: (v) {
                          setState(() {
                            _selectedTeamId = v;
                            _selectedAthleteId = 'all';
                          });
                        },
                        athleteItems: athleteItems,
                        selectedAthleteId: _selectedAthleteId,
                        onAthleteChanged: (v) {
                          setState(() => _selectedAthleteId = v);
                        },
                        range: _range,
                        onRangeChanged: (v) {
                          setState(() => _range = v);
                        },
                      ),

                      const SizedBox(height: 14),

                      // KPI
                      _SectionCard(
                        title: 'Özet KPI',
                        height: 132,
                        child: Row(
                          children: [
                            Expanded(
                              child: _KpiCard(
                                title: 'Ort. Hidrasyon',
                                value: '${kpi.avgHydration.toStringAsFixed(1)} L',
                                accent: const Color(0xFF28D7FF),
                                icon: Icons.water_drop_rounded,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _KpiCard(
                                title: 'Risk Oranı',
                                value: '%${kpi.riskPercent}',
                                accent: kpi.riskPercent >= 70
                                    ? const Color(0xFFFF4D4D)
                                    : const Color(0xFFFFB020),
                                icon: Icons.warning_amber_rounded,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _KpiCard(
                                title: 'En Kötü Seviye',
                                value: kpi.worstLevel.toString(),
                                accent: const Color(0xFFFFB020),
                                icon: Icons.trending_down_rounded,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _KpiCard(
                                title: 'Trend',
                                value: kpi.trend == _HydrationTrend.up
                                    ? '↑'
                                    : kpi.trend == _HydrationTrend.down
                                        ? '↓'
                                        : '→',
                                accent: kpi.trend == _HydrationTrend.up
                                    ? const Color(0xFF61FF7A)
                                    : kpi.trend == _HydrationTrend.down
                                        ? const Color(0xFFFF4D4D)
                                        : Colors.grey,
                                icon: Icons.show_chart_rounded,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 14),

                      // Main grid
                      if (isWide)
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              flex: 7,
                              child: Column(
                                children: [
                                  _SectionCard(
                                    title: 'Hidrasyon Trend Grafiği',
                                    height: 340,
                                    child: _HydrationTrendChart(
                                      key: ValueKey(
                                        '$effectiveTeamId-$_selectedAthleteId-$_range-${chartSpots.length}',
                                      ),
                                      spots: chartSpots,
                                      range: _range,
                                    ),
                                  ),
                                  const SizedBox(height: 14),
                                  _AiCommentCard(kpi: kpi, range: _range),
                                ],
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              flex: 5,
                              child: _SectionCard(
                                title: 'Yüksek Riskli Sporcular',
                                height: 520,
                                child: _HighRiskList(
                                  items: riskItems,
                                  onTapAthlete: (athleteId) {
                                    setState(() => _selectedAthleteId = athleteId);
                                  },
                                ),
                              ),
                            ),
                          ],
                        )
                      else
                        Column(
                          children: [
                            _SectionCard(
                              title: 'Hidrasyon Trend Grafiği',
                              height: 340,
                              child: _HydrationTrendChart(
                                key: ValueKey(
                                  '$effectiveTeamId-$_selectedAthleteId-$_range-${chartSpots.length}',
                                ),
                                spots: chartSpots,
                                range: _range,
                              ),
                            ),
                            const SizedBox(height: 14),
                            _AiCommentCard(kpi: kpi, range: _range),
                            const SizedBox(height: 14),
                            _SectionCard(
                              title: 'Yüksek Riskli Sporcular',
                              height: 520,
                              child: _HighRiskList(
                                items: riskItems,
                                onTapAthlete: (athleteId) {
                                  setState(() => _selectedAthleteId = athleteId);
                                },
                              ),
                            ),
                          ],
                        ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  List<_Team> _availableTeams() {
    final all = _scope.teams;
    final allowed = widget.allowedTeamIds;
    if (allowed == null || allowed.isEmpty) return all;
    final filtered = all.where((t) => allowed.contains(t.id)).toList();
    return filtered.isEmpty ? all : filtered;
  }

  List<FlSpot> _buildSpots({
    required _Range range,
    required String teamId,
    required String athleteId,
  }) {
    final points = switch (range) {
      _Range.daily => 7,
      _Range.weekly => 12,
      _Range.monthly => 12,
    };

    final base = 1.6;
    final teamBias = (teamId.hashCode.abs() % 9) * 0.08;
    final athleteBias = (athleteId.hashCode.abs() % 9) * 0.06;

    final seed = teamId.hashCode ^ athleteId.hashCode ^ range.index;
    final rng = Random(seed);

    final spots = <FlSpot>[];
    for (var i = 0; i < points; i++) {
      final wave = sin((i / (points - 1)) * pi) * 0.35;
      final noise = (rng.nextDouble() - 0.5) * 0.22;
      final value = (base + teamBias + athleteBias + wave + noise).clamp(0.6, 3.6);
      spots.add(FlSpot(i.toDouble(), value));
    }
    return spots;
  }

  _HydrationKpi _buildKpi({
    required List<String> athleteIds,
    required _Range range,
    required String teamId,
  }) {
    final now = DateTime.now();
    final days = range == _Range.daily
        ? 7
        : range == _Range.weekly
            ? 21
            : 90;

    // Test logs (şimdilik gerçek veriye bağlamıyoruz)
    final logs = <_HydrationLog>[];
    for (final a in athleteIds.isEmpty ? <String>['tmp'] : athleteIds) {
      final seed = teamId.hashCode ^ a.hashCode ^ range.index;
      final rng = Random(seed);

      for (var i = 0; i < days; i++) {
        final water = (1.4 + (rng.nextDouble() * 1.6)).clamp(0.6, 3.2);
        final urine = 2 + rng.nextInt(6); // 2..7
        logs.add(
          _HydrationLog(
            athleteId: a,
            date: now.subtract(Duration(days: i)),
            urineLevel: urine,
            waterLiters: water,
          ),
        );
      }
    }

    final avg = logs.isEmpty ? 0.0 : logs.map((e) => e.waterLiters).reduce((a, b) => a + b) / logs.length;

    // Risk: düşük su + yüksek idrar rengi
    final riskRaw = logs.isEmpty
        ? 0
        : logs.map((e) {
            final w = (1 - (e.waterLiters / 3.2)).clamp(0.0, 1.0);
            final u = ((e.urineLevel - 1) / 8).clamp(0.0, 1.0);
            return (w * 55 + u * 45).round();
          }).reduce(max);

    final worst = logs.isEmpty ? 0 : logs.map((e) => e.urineLevel).reduce(max);

    // Trend: son dönem ortalaması ile ilk dönem ortalaması kıyas
    final sorted = [...logs]..sort((a, b) => a.date.compareTo(b.date));
    final half = max(1, (sorted.length / 2).floor());
    final firstAvg = sorted.take(half).map((e) => e.waterLiters).reduce((a, b) => a + b) / max(1, half);
    final lastAvg = sorted.skip(max(0, sorted.length - half)).map((e) => e.waterLiters).reduce((a, b) => a + b) / max(1, half);

    final trend = (lastAvg - firstAvg) >= 0.12
        ? _HydrationTrend.up
        : (firstAvg - lastAvg) >= 0.12
            ? _HydrationTrend.down
            : _HydrationTrend.flat;

    return _HydrationKpi(
      avgHydration: avg,
      riskPercent: riskRaw.clamp(0, 99),
      worstLevel: worst,
      trend: trend,
    );
  }

  List<_RiskAthlete> _buildRiskList({required String teamId}) {
    final list = _scope.athletesForTeam(teamId);
    final items = list.map((a) {
      final seed = (teamId.hashCode ^ a.id.hashCode).abs() % 1000;
      final percent = 38 + (seed % 60); // 38..97
      final label = percent >= 70 ? 'KRİTİK' : 'ORTA';
      final color = percent >= 70 ? const Color(0xFFFF4D4D) : const Color(0xFFFFB020);

      final rng = Random(seed);
      final boxes = List.generate(3, (_) => 2 + rng.nextInt(6)); // urine levels

      return _RiskAthlete(
        id: a.id,
        name: a.name,
        avatarSeed: a.avatarSeed,
        riskPercent: percent,
        riskLabel: label,
        riskColor: color,
        boxes: boxes,
      );
    }).toList();

    items.sort((a, b) => b.riskPercent.compareTo(a.riskPercent));
    return items.take(10).toList();
  }
}

/* ---------------- UI Pieces ---------------- */

class _Header extends StatelessWidget {
  const _Header({required this.roleLabel, required this.subtitle});

  final String roleLabel;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(Icons.opacity_rounded, color: Color(0xFF28D7FF), size: 22),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Hidrasyon Analitiği',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.2,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: TextStyle(
                  color: Colors.white.withOpacity(0.64),
                  fontSize: 12.5,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
        _Pill(text: roleLabel),
      ],
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill({required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: Colors.white.withOpacity(0.10)),
        color: Colors.white.withOpacity(0.06),
      ),
      child: Text(
        text,
        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 12),
      ),
    );
  }
}

class _HeaderFilters extends StatelessWidget {
  const _HeaderFilters({
    required this.teams,
    required this.selectedTeamId,
    required this.onTeamChanged,
    required this.athleteItems,
    required this.selectedAthleteId,
    required this.onAthleteChanged,
    required this.range,
    required this.onRangeChanged,
  });

  final List<_Team> teams;
  final String selectedTeamId;
  final ValueChanged<String> onTeamChanged;

  final List<_Athlete> athleteItems;
  final String selectedAthleteId;
  final ValueChanged<String> onAthleteChanged;

  final _Range range;
  final ValueChanged<_Range> onRangeChanged;

  @override
  Widget build(BuildContext context) {
    final teamList = <_Team>[
      const _Team(id: 'all', name: 'Tüm Takımlar'),
      ...teams,
    ];

    return Row(
      children: [
        _DropdownTeam(
          value: selectedTeamId,
          items: teamList,
          onChanged: onTeamChanged,
          width: 220,
        ),
        const SizedBox(width: 10),
        _DropdownAthlete(
          value: selectedAthleteId,
          items: athleteItems,
          onChanged: onAthleteChanged,
          width: 240,
        ),
        const Spacer(),
        _RangeToggle(value: range, onChanged: onRangeChanged),
      ],
    );
  }
}

class _DropdownTeam extends StatelessWidget {
  const _DropdownTeam({
    required this.value,
    required this.items,
    required this.onChanged,
    required this.width,
  });

  final String value;
  final List<_Team> items;
  final ValueChanged<String> onChanged;
  final double width;

  @override
  Widget build(BuildContext context) {
    return _Glass(
      width: width,
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          dropdownColor: const Color(0xFF121A27),
          iconEnabledColor: Colors.white.withOpacity(0.8),
          items: items
              .map(
                (e) => DropdownMenuItem<String>(
                  value: e.id,
                  child: Text(
                    e.name,
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
                  ),
                ),
              )
              .toList(),
          onChanged: (v) {
            if (v != null) onChanged(v);
          },
        ),
      ),
    );
  }
}

class _DropdownAthlete extends StatelessWidget {
  const _DropdownAthlete({
    required this.value,
    required this.items,
    required this.onChanged,
    required this.width,
  });

  final String value;
  final List<_Athlete> items;
  final ValueChanged<String> onChanged;
  final double width;

  @override
  Widget build(BuildContext context) {
    return _Glass(
      width: width,
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          dropdownColor: const Color(0xFF121A27),
          iconEnabledColor: Colors.white.withOpacity(0.8),
          items: items
              .map(
                (e) => DropdownMenuItem<String>(
                  value: e.id,
                  child: Row(
                    children: [
                      _Avatar(seed: e.avatarSeed, size: 22),
                      const SizedBox(width: 10),
                      Text(
                        e.name,
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ),
              )
              .toList(),
          onChanged: (v) {
            if (v != null) onChanged(v);
          },
        ),
      ),
    );
  }
}

class _RangeToggle extends StatelessWidget {
  const _RangeToggle({required this.value, required this.onChanged});

  final _Range value;
  final ValueChanged<_Range> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _ToggleChip(
          text: 'Günlük',
          active: value == _Range.daily,
          onTap: () => onChanged(_Range.daily),
        ),
        const SizedBox(width: 8),
        _ToggleChip(
          text: 'Haftalık',
          active: value == _Range.weekly,
          onTap: () => onChanged(_Range.weekly),
        ),
        const SizedBox(width: 8),
        _ToggleChip(
          text: 'Aylık',
          active: value == _Range.monthly,
          onTap: () => onChanged(_Range.monthly),
        ),
      ],
    );
  }
}

class _ToggleChip extends StatelessWidget {
  const _ToggleChip({required this.text, required this.active, required this.onTap});

  final String text;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final border = active ? const Color(0xFF28D7FF) : Colors.white.withOpacity(0.10);
    final fill = active ? const Color(0xFF0E2430) : Colors.white.withOpacity(0.06);
    final glow = active ? const Color(0xFF28D7FF) : Colors.transparent;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(999),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(999),
          color: fill,
          border: Border.all(color: border),
          boxShadow: [
            if (active)
              BoxShadow(
                color: glow.withOpacity(0.20),
                blurRadius: 18,
                spreadRadius: 1,
              ),
          ],
        ),
        child: Text(
          text,
          style: TextStyle(
            color: Colors.white.withOpacity(active ? 0.95 : 0.75),
            fontWeight: FontWeight.w800,
            fontSize: 12,
          ),
        ),
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({required this.title, required this.child, required this.height});

  final String title;
  final Widget child;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color: Colors.white.withOpacity(0.05),
        border: Border.all(color: Colors.white.withOpacity(0.10)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.35),
            blurRadius: 18,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Text(
                title,
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 13.5),
              ),
              const Spacer(),
            ],
          ),
          const SizedBox(height: 12),
          Expanded(child: child),
        ],
      ),
    );
  }
}

class _KpiCard extends StatelessWidget {
  const _KpiCard({
    required this.title,
    required this.value,
    required this.accent,
    required this.icon,
  });

  final String title;
  final String value;
  final Color accent;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 14, 14, 14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.white.withOpacity(0.04),
        border: Border.all(color: Colors.white.withOpacity(0.08)),
      ),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: accent.withOpacity(0.14),
              border: Border.all(color: accent.withOpacity(0.30)),
              boxShadow: [
                BoxShadow(color: accent.withOpacity(0.15), blurRadius: 18, spreadRadius: 1),
              ],
            ),
            child: Icon(icon, color: accent, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(color: Colors.white.withOpacity(0.70), fontWeight: FontWeight.w700, fontSize: 12),
                ),
                const SizedBox(height: 6),
                Text(
                  value,
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 20),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AiCommentCard extends StatelessWidget {
  const _AiCommentCard({required this.kpi, required this.range});

  final _HydrationKpi kpi;
  final _Range range;

  @override
  Widget build(BuildContext context) {
    final rangeText = switch (range) {
      _Range.daily => 'son 7 gün',
      _Range.weekly => 'son 3 hafta',
      _Range.monthly => 'son 3 ay',
    };

    final trendText = kpi.trend == _HydrationTrend.up
        ? 'artış'
        : kpi.trend == _HydrationTrend.down
            ? 'düşüş'
            : 'stabil';

    final riskText = kpi.riskPercent >= 70
        ? 'KRİTİK'
        : kpi.riskPercent >= 55
            ? 'ORTA'
            : 'İYİ';

    final msg = StringBuffer()
      ..writeln('AI Yorumu')
      ..writeln('• $rangeText içinde hidrasyon ortalaması ${kpi.avgHydration.toStringAsFixed(1)}L.')
      ..writeln('• Trend: $trendText.')
      ..writeln('• Risk durumu: $riskText (%${kpi.riskPercent}).')
      ..writeln('• Öneri: Antrenman günlerinde su tüketimini +0.3L artır ve idrar rengi 1–3 aralığını hedefle.');

    return _SectionCard(
      title: 'AI Öneri',
      height: 190,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: const Color(0xFF0E1622),
          border: Border.all(color: const Color(0xFF28D7FF).withOpacity(0.25)),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF28D7FF).withOpacity(0.10),
              blurRadius: 22,
              spreadRadius: 1,
            ),
          ],
        ),
        child: Row(
          children: [
            const Icon(Icons.auto_awesome_rounded, color: Color(0xFF28D7FF)),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                msg.toString(),
                style: TextStyle(
                  color: Colors.white.withOpacity(0.86),
                  fontSize: 12.8,
                  height: 1.35,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HydrationTrendChart extends StatelessWidget {
  const _HydrationTrendChart({super.key, required this.spots, required this.range});

  final List<FlSpot> spots;
  final _Range range;

  @override
  Widget build(BuildContext context) {
    final maxY = 3.6;
    final minY = 0.6;

    return Container(
      padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: const Color(0xFF0E1622),
        border: Border.all(color: Colors.white.withOpacity(0.08)),
      ),
      child: LineChart(
        LineChartData(
          minX: 0,
          maxX: max(0, spots.length - 1).toDouble(),
          minY: minY,
          maxY: maxY,
          gridData: FlGridData(show: false),
          borderData: FlBorderData(show: false),
          titlesData: FlTitlesData(
            leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 28,
                getTitlesWidget: (value, meta) {
                  final i = value.toInt();
                  final label = _xLabel(i, range);
                  return Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(
                      label,
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.55),
                        fontSize: 10.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          lineBarsData: [
            LineChartBarData(
              spots: spots,
              isCurved: true,
              curveSmoothness: 0.35,
              barWidth: 3.2,
              dotData: FlDotData(
                show: true,
                getDotPainter: (spot, percent, bar, index) {
                  final c = _riskColor(spot.y);
                  return FlDotCirclePainter(
                    radius: 3.4,
                    color: c,
                    strokeWidth: 2,
                    strokeColor: Colors.black.withOpacity(0.35),
                  );
                },
              ),
              gradient: const LinearGradient(
                colors: [
                  Color(0xFF61FF7A),
                  Color(0xFFFFB020),
                  Color(0xFFFF4D4D),
                ],
              ),
              belowBarData: BarAreaData(
                show: true,
                gradient: LinearGradient(
                  colors: [
                    const Color(0xFF61FF7A).withOpacity(0.10),
                    const Color(0xFFFFB020).withOpacity(0.08),
                    const Color(0xFFFF4D4D).withOpacity(0.06),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
          ],
          lineTouchData: LineTouchData(
            handleBuiltInTouches: true,
            touchTooltipData: LineTouchTooltipData(
              tooltipBgColor: const Color(0xFF0B0F14).withOpacity(0.90),
              tooltipRoundedRadius: 12,
              getTooltipItems: (touchedSpots) {
                return touchedSpots.map((s) {
                  final label = _riskLabel(s.y);
                  return LineTooltipItem(
                    'Su: ${s.y.toStringAsFixed(1)}L\n$label',
                    TextStyle(color: Colors.white.withOpacity(0.92), fontWeight: FontWeight.w800, fontSize: 12),
                  );
                }).toList();
              },
            ),
          ),
        ),
        duration: const Duration(milliseconds: 220),
      ),
    );
  }

  static String _xLabel(int i, _Range range) {
    return switch (range) {
      _Range.daily => 'G${i + 1}',
      _Range.weekly => 'H${i + 1}',
      _Range.monthly => 'A${i + 1}',
    };
  }

  static Color _riskColor(double liters) {
    if (liters >= 2.3) return const Color(0xFF61FF7A);
    if (liters >= 1.6) return const Color(0xFFFFB020);
    return const Color(0xFFFF4D4D);
  }

  static String _riskLabel(double liters) {
    if (liters >= 2.3) return 'Durum: İYİ';
    if (liters >= 1.6) return 'Durum: ORTA RİSK';
    return 'Durum: YÜKSEK RİSK';
  }
}

class _HighRiskList extends StatelessWidget {
  const _HighRiskList({required this.items, required this.onTapAthlete});

  final List<_RiskAthlete> items;
  final ValueChanged<String> onTapAthlete;

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return Center(
        child: Text(
          'Riskli sporcu bulunamadı',
          style: TextStyle(color: Colors.white.withOpacity(0.70), fontWeight: FontWeight.w700),
        ),
      );
    }

    return ListView.separated(
      itemCount: items.length,
      separatorBuilder: (_, __) => Divider(color: Colors.white.withOpacity(0.08), height: 18),
      itemBuilder: (context, i) {
        final a = items[i];
        return InkWell(
          onTap: () => onTapAthlete(a.id),
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              children: [
                _Avatar(seed: a.avatarSeed, size: 40),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        a.name,
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 13),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          _MiniBoxes(boxes: a.boxes, color: a.riskColor),
                          const SizedBox(width: 10),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(999),
                              color: a.riskColor.withOpacity(0.12),
                              border: Border.all(color: a.riskColor.withOpacity(0.35)),
                            ),
                            child: Text(
                              '${a.riskLabel} • %${a.riskPercent}',
                              style: TextStyle(color: Colors.white.withOpacity(0.92), fontWeight: FontWeight.w900, fontSize: 11),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right_rounded, color: Colors.white54),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _MiniBoxes extends StatelessWidget {
  const _MiniBoxes({required this.boxes, required this.color});

  final List<int> boxes;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: boxes.map((v) {
        final isBad = v >= 6;
        final c = isBad ? const Color(0xFFFF4D4D) : color;
        return Container(
          width: 12,
          height: 12,
          margin: const EdgeInsets.only(right: 6),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
            color: c.withOpacity(0.18),
            border: Border.all(color: c.withOpacity(0.45)),
          ),
        );
      }).toList(),
    );
  }
}

class _Avatar extends StatelessWidget {
  const _Avatar({required this.seed, required this.size});

  final int seed;
  final double size;

  @override
  Widget build(BuildContext context) {
    final rng = Random(seed == 0 ? 77 : seed);
    final hue = rng.nextInt(360).toDouble();

    final bg = HSVColor.fromAHSV(1, hue, 0.45, 0.85).toColor();
    final fg = HSVColor.fromAHSV(1, (hue + 30) % 360, 0.55, 0.95).toColor();

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(size / 2),
        gradient: LinearGradient(colors: [bg.withOpacity(0.90), fg.withOpacity(0.90)]),
        border: Border.all(color: Colors.white.withOpacity(0.10)),
        boxShadow: [
          BoxShadow(color: bg.withOpacity(0.18), blurRadius: 18, spreadRadius: 1),
        ],
      ),
      child: const Icon(Icons.person_rounded, color: Colors.white, size: 18),
    );
  }
}

class _Glass extends StatelessWidget {
  const _Glass({required this.child, required this.width});

  final Widget child;
  final double width;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: Colors.white.withOpacity(0.06),
        border: Border.all(color: Colors.white.withOpacity(0.10)),
      ),
      child: child,
    );
  }
}

/* ---------------- Mock domain ---------------- */

enum _Range { daily, weekly, monthly }

enum _HydrationTrend { up, down, flat }

class _HydrationKpi {
  const _HydrationKpi({
    required this.avgHydration,
    required this.riskPercent,
    required this.worstLevel,
    required this.trend,
  });

  final double avgHydration;
  final int riskPercent;
  final int worstLevel;
  final _HydrationTrend trend;
}

class _HydrationLog {
  const _HydrationLog({
    required this.athleteId,
    required this.date,
    required this.urineLevel,
    required this.waterLiters,
  });

  final String athleteId;
  final DateTime date;
  final int urineLevel;
  final double waterLiters;
}

class _Team {
  const _Team({required this.id, required this.name});
  final String id;
  final String name;
}

class _Athlete {
  const _Athlete({required this.id, required this.name, required this.avatarSeed});
  final String id;
  final String name;
  final int avatarSeed;
}

class _RiskAthlete {
  const _RiskAthlete({
    required this.id,
    required this.name,
    required this.avatarSeed,
    required this.riskLabel,
    required this.riskColor,
    required this.boxes,
    required this.riskPercent,
  });

  final String id;
  final String name;
  final int avatarSeed;

  final String riskLabel;
  final Color riskColor;

  final List<int> boxes;
  final int riskPercent;
}

class _MockScope {
  _MockScope({required this.teams, required this.athletesByTeam});

  final List<_Team> teams;
  final Map<String, List<_Athlete>> athletesByTeam;

  List<_Athlete> athletesForTeam(String teamId) => athletesByTeam[teamId] ?? const [];

  static _MockScope build() {
    final teams = const [
      _Team(id: 'u11', name: 'U11'),
      _Team(id: 'u12', name: 'U12'),
      _Team(id: 'u13', name: 'U13'),
      _Team(id: 'u14', name: 'U14'),
      _Team(id: 'u15', name: 'U15'),
      _Team(id: 'u16', name: 'U16'),
      _Team(id: 'u17', name: 'U17'),
      _Team(id: 'u19', name: 'U19'),
      _Team(id: 'a', name: 'A Takım'),
    ];

    final map = <String, List<_Athlete>>{};
    for (final t in teams) {
      final base = t.id.hashCode.abs();
      map[t.id] = List.generate(12, (i) {
        final seed = base + i * 17;
        return _Athlete(
          id: '${t.id}_ath_$i',
          name: '${t.name} Sporcu ${i + 1}',
          avatarSeed: seed,
        );
      });
    }

    return _MockScope(teams: teams, athletesByTeam: map);
  }
}

