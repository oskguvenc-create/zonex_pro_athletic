import 'package:flutter/material.dart';
import '../../shared/widgets/app_scaffold.dart';

class AdminDashboardPage extends StatelessWidget {
  const AdminDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'Admin Panel',
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Genel Durum',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),

            /// KPI FULL WIDTH
            Row(
              children: const [
                Expanded(
                  child: _StatCard(
                    title: 'Bekleyen Kayıtlar',
                    value: '0',
                    colors: [Color(0xFFFFA726), Color(0xFFFF7043)],
                    icon: Icons.hourglass_empty,
                  ),
                ),
                SizedBox(width: 20),
                Expanded(
                  child: _StatCard(
                    title: 'Sporcular',
                    value: '0',
                    colors: [Color(0xFF42A5F5), Color(0xFF1E88E5)],
                    icon: Icons.sports_soccer,
                  ),
                ),
                SizedBox(width: 20),
                Expanded(
                  child: _StatCard(
                    title: 'Antrenörler',
                    value: '0',
                    colors: [Color(0xFFAB47BC), Color(0xFF8E24AA)],
                    icon: Icons.people_alt,
                  ),
                ),
                SizedBox(width: 20),
                Expanded(
                  child: _StatCard(
                    title: 'Takımlar',
                    value: '0',
                    colors: [Color(0xFF66BB6A), Color(0xFF43A047)],
                    icon: Icons.groups,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 48),
            const Text(
              'Yönetim',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),

            /// RENKLİ YÖNETİM KARTLARI
            Wrap(
              spacing: 20,
              runSpacing: 20,
              children: const [
                _ActionCard(
                  title: 'Bekleyen Kayıtlar',
                  icon: Icons.verified_user,
                  bg: Color(0xFFEDE7F6),
                ),
                _ActionCard(
                  title: 'Sporcu Yönetimi',
                  icon: Icons.sports,
                  bg: Color(0xFFE3F2FD),
                ),
                _ActionCard(
                  title: 'Antrenör Yönetimi',
                  icon: Icons.badge,
                  bg: Color(0xFFF3E5F5),
                ),
                _ActionCard(
                  title: 'Takım & Kategori',
                  icon: Icons.groups,
                  bg: Color(0xFFE8F5E9),
                ),
                _ActionCard(
                  title: 'Sistem Ayarları',
                  icon: Icons.settings,
                  bg: Color(0xFFFFF3E0),
                ),
                _ActionCard(
                  title: 'Raporlar',
                  icon: Icons.bar_chart,
                  bg: Color(0xFFE1F5FE),
                ),
                _ActionCard(
                  title: 'Performance Dashboard',
                  icon: Icons.dashboard_customize,
                  bg: Color(0xFFF1F8E9),
                ),
              ],
            ),

            const SizedBox(height: 48),
            const Text(
              'Analitik (yakında)',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),

            /// ANALİTİK GENİŞ
            Container(
              height: 360,
              width: double.infinity,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                'Analitik grafikleri Firestore bağlanınca gelecek',
                style: TextStyle(color: Colors.black54),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// KPI CARD — FULL WIDTH + HOVER
class _StatCard extends StatefulWidget {
  final String title;
  final String value;
  final List<Color> colors;
  final IconData icon;

  const _StatCard({
    required this.title,
    required this.value,
    required this.colors,
    required this.icon,
  });

  @override
  State<_StatCard> createState() => _StatCardState();
}

class _StatCardState extends State<_StatCard> {
  bool hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => hover = true),
      onExit: (_) => setState(() => hover = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        height: 150,
        padding: const EdgeInsets.all(22),
        transform:
            hover ? (Matrix4.identity()..translate(0.0, -6.0)) : Matrix4.identity(),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          gradient: LinearGradient(colors: widget.colors),
          boxShadow: hover
              ? [
                  BoxShadow(
                    color: widget.colors.last.withOpacity(0.45),
                    blurRadius: 22,
                  )
                ]
              : [],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(widget.icon, color: Colors.white, size: 28),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  widget.value,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// ACTION CARD — RENKLİ
class _ActionCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color bg;

  const _ActionCard({
    required this.title,
    required this.icon,
    required this.bg,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 280,
      height: 78,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.deepPurple),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
          ),
          const Icon(Icons.chevron_right, color: Colors.black54),
        ],
      ),
    );
  }
}
