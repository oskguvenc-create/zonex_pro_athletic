import 'package:flutter/material.dart';

class AdminHydrationAnalyticsPage extends StatelessWidget {
  const AdminHydrationAnalyticsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF020617),
      appBar: AppBar(
        backgroundColor: const Color(0xFF020617),
        title: const Text('Hydration Analytics'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Üst filtre alanı (UI iskeleti)
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                _Pill(label: 'Günlük'),
                _Pill(label: 'Haftalık'),
                _Pill(label: 'Aylık'),
                _Pill(label: 'Takımlar'),
                _Pill(label: 'Sporcular'),
              ],
            ),
            const SizedBox(height: 18),

            // Trend / Grafik placeholder (FAZ 5-6’da zenginleşecek)
            Container(
              height: 220,
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xFF0B1220),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: const Color(0xFF1E293B)),
              ),
              child: const Center(
                child: Text(
                  'Hydration Trend Chart (placeholder)',
                  style: TextStyle(color: Color(0xFF94A3B8), fontWeight: FontWeight.w600),
                ),
              ),
            ),
            const SizedBox(height: 18),

            // Riskli sporcular listesi + AI tavsiye placeholder
            Expanded(
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: const Color(0xFF0B1220),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: const Color(0xFF1E293B)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            'En Riskli Sporcular',
                            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800),
                          ),
                          SizedBox(height: 10),
                          _RiskRow(name: '—', team: '—', risk: '—'),
                          _RiskRow(name: '—', team: '—', risk: '—'),
                          _RiskRow(name: '—', team: '—', risk: '—'),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: const Color(0xFF0B1220),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: const Color(0xFF1E293B)),
                      ),
                      child: const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'AI Tavsiye',
                            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800),
                          ),
                          SizedBox(height: 10),
                          Text(
                            'Veri Firestore’dan gelince otomatik öneri üretilecek.\n'
                            '(Şimdilik iskelet)',
                            style: TextStyle(color: Color(0xFF94A3B8), height: 1.4),
                          ),
                        ],
                      ),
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

class _Pill extends StatelessWidget {
  final String label;
  const _Pill({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF0B1220),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: const Color(0xFF1E293B)),
      ),
      child: Text(
        label,
        style: const TextStyle(color: Color(0xFFE2E8F0), fontWeight: FontWeight.w700),
      ),
    );
  }
}

class _RiskRow extends StatelessWidget {
  final String name;
  final String team;
  final String risk;

  const _RiskRow({required this.name, required this.team, required this.risk});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Expanded(
            child: Text(
              name,
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              team,
              style: const TextStyle(color: Color(0xFF94A3B8), fontWeight: FontWeight.w600),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(width: 10),
          Text(
            risk,
            style: const TextStyle(color: Color(0xFF60A5FA), fontWeight: FontWeight.w800),
          ),
        ],
      ),
    );
  }
}
