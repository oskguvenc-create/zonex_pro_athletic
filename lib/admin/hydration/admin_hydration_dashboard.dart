import 'package:flutter/material.dart';

class AdminHydrationDashboard extends StatelessWidget {
  const AdminHydrationDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F3F8),
      body: Row(
        children: [
          // LEFT SIDEBAR (placeholder)
          Container(
            width: 220,
            color: const Color(0xFF0E1A2B),
            padding: const EdgeInsets.all(16),
            child: const Align(
              alignment: Alignment.topLeft,
              child: Text(
                'ZoneX Pro',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          // MAIN CONTENT
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Hydration Analytics',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Scrollable content
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.only(bottom: 24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildTopStatsResponsive(),
                          const SizedBox(height: 18),
                          _buildHighRiskSection(),
                          const SizedBox(height: 18),
                          _buildGradientPanel(),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Responsive grid that guarantees a safe card height so StatCard never overflows.
  static Widget _buildTopStatsResponsive() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double availableW = constraints.maxWidth;

        // Choose columns based on width (desktop/tablet friendly)
        int crossAxisCount = 4;
        if (availableW < 1100) crossAxisCount = 3;
        if (availableW < 820) crossAxisCount = 2;
        if (availableW < 520) crossAxisCount = 1;

        const double spacing = 16;
        final double cardW =
            (availableW - (spacing * (crossAxisCount - 1))) / crossAxisCount;

        // GUARANTEED HEIGHT (fixes your overflow)
        const double desiredH = 120;

        final double childAspectRatio = cardW / desiredH;

        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: 4,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            mainAxisSpacing: spacing,
            crossAxisSpacing: spacing,
            childAspectRatio: childAspectRatio,
          ),
          itemBuilder: (context, index) {
            switch (index) {
              case 0:
                return const _StatCard(
                  title: 'High Risk Athletes',
                  value: '- L',
                  subtitle: 'Avg Hydration',
                  color: Colors.teal,
                );
              case 1:
                return const _StatCard(
                  title: 'Risk %',
                  value: '- %',
                  subtitle: 'Risk',
                  color: Colors.orange,
                );
              case 2:
                return const _StatCard(
                  title: 'Worst Level',
                  value: '- L',
                  subtitle: 'Worst',
                  color: Colors.deepOrange,
                );
              default:
                return const _StatCard(
                  title: 'Trend',
                  value: 'DOWN',
                  subtitle: 'Trend',
                  color: Colors.redAccent,
                );
            }
          },
        );
      },
    );
  }

  static Widget _buildHighRiskSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'High Risk Athletes',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 10),

        // Simple toggle placeholder
        Row(
          children: [
            _chip('Daily', selected: true),
            const SizedBox(width: 8),
            _chip('Weekly'),
            const SizedBox(width: 8),
            _chip('Monthly'),
          ],
        ),

        const SizedBox(height: 12),

        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: List.generate(
            4,
            (index) => Container(
              width: 280,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.red.shade300, width: 1),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Player One',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Severe dehydration risk. Immediate action required.',
                    style: TextStyle(fontSize: 12),
                  ),
                  SizedBox(height: 8),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      'HIGH',
                      style: TextStyle(
                        color: Colors.red,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  static Widget _chip(String label, {bool selected = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: selected ? Colors.black87 : Colors.grey.shade200,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.black12),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: selected ? Colors.white : Colors.black87,
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
      ),
    );
  }

  static Widget _buildGradientPanel() {
    return ConstrainedBox(
      constraints: const BoxConstraints(
        minHeight: 220,
        maxHeight: 320,
      ),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.green.shade900,
              Colors.orange.shade800,
              Colors.red.shade900,
            ],
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: const [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 12,
              offset: Offset(0, 6),
            ),
          ],
        ),
        child: const Center(
          child: Text(
            '(placeholder)',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 16,
            ),
          ),
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final String subtitle;
  final Color color;

  const _StatCard({
    required this.title,
    required this.value,
    required this.subtitle,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        // IMPORTANT: Spacer() yerine spaceBetween -> overflow fix
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),

          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          Text(
            subtitle,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
