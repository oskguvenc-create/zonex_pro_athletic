import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../layout/admin_scaffold.dart';

class AdminDashboardPage extends StatelessWidget {
  /// Admin ekranını tasarım olarak ayağa kaldırıyoruz.
  /// Yetki kontrolü (admin/coach) GatePage + router tarafında zaten yapılacak.
  const AdminDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Şimdilik admin gibi davranıyoruz (tasarım). Role/Yetki bağlamasını sonra net bağlayacağız.
    const isAdmin = true;

    return AdminScaffold(
      title: 'Admin Panel',
      isAdmin: isAdmin,
      onLogout: () async {
        // TODO: FirebaseAuth signOut bağlanacak
      },
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Genel Durum', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
            const SizedBox(height: 16),

            LayoutBuilder(
              builder: (context, c) {
                final w = c.maxWidth;
                final cols = w >= 1100 ? 4 : (w >= 820 ? 2 : 1);
                final gap = 14.0;
                final cardW = (w - (cols - 1) * gap) / cols;

                return Wrap(
                  spacing: gap,
                  runSpacing: gap,
                  children: [
                    _StatCard(
                      width: cardW,
                      title: 'Bekleyen Kayıtlar',
                      value: '0',
                      icon: Icons.hourglass_bottom_rounded,
                      gradient: const LinearGradient(colors: [Color(0xFFFFA726), Color(0xFFFF7043)]),
                    ),
                    _StatCard(
                      width: cardW,
                      title: 'Sporcular',
                      value: '0',
                      icon: Icons.sports_soccer_rounded,
                      gradient: const LinearGradient(colors: [Color(0xFF42A5F5), Color(0xFF1E88E5)]),
                    ),
                    _StatCard(
                      width: cardW,
                      title: 'Antrenörler',
                      value: '0',
                      icon: Icons.people_alt_rounded,
                      gradient: const LinearGradient(colors: [Color(0xFFAB47BC), Color(0xFF8E24AA)]),
                    ),
                    _StatCard(
                      width: cardW,
                      title: 'Takımlar',
                      value: '0',
                      icon: Icons.groups_rounded,
                      gradient: const LinearGradient(colors: [Color(0xFF66BB6A), Color(0xFF43A047)]),
                    ),
                  ],
                );
              },
            ),

            const SizedBox(height: 22),
            const Text('Yönetim', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
            const SizedBox(height: 12),

            LayoutBuilder(
              builder: (context, c) {
                final w = c.maxWidth;
                final cols = w >= 1100 ? 5 : (w >= 820 ? 3 : (w >= 520 ? 2 : 1));
                final gap = 14.0;
                final cardW = (w - (cols - 1) * gap) / cols;

                final cards = <_ActionCardData>[
                  _ActionCardData(
                    title: 'Bekleyen Kayıtlar',
                    icon: Icons.verified_user_rounded,
                    onTap: () {},
                  ),
                  _ActionCardData(
                    title: 'Sporcu Yönetimi',
                    icon: Icons.sports_soccer_rounded,
                    onTap: () {},
                  ),
                  _ActionCardData(
                    title: 'Antrenör Yönetimi',
                    icon: Icons.badge_rounded,
                    onTap: () {},
                  ),
                  _ActionCardData(
                    title: 'Takım & Kategori',
                    icon: Icons.groups_rounded,
                    onTap: () {},
                  ),
                  _ActionCardData(
                    title: 'Sistem Ayarları',
                    icon: Icons.settings_rounded,
                    onTap: () {},
                  ),
                  _ActionCardData(
                    title: 'Raporlar',
                    icon: Icons.bar_chart_rounded,
                    onTap: () {},
                  ),

                  // ✅ Admin'den performance dashboard'a geçiş
                  _ActionCardData(
                    title: 'Performance Dashboard',
                    icon: Icons.dashboard_customize_rounded,
                    onTap: () {
                      context.go('/performance/dashboard');
                    },
                    accentBlue: true,
                  ),
                ];

                return Wrap(
                  spacing: gap,
                  runSpacing: gap,
                  children: [
                    for (final card in cards) _ActionCard(width: cardW, data: card),
                  ],
                );
              },
            ),

            const SizedBox(height: 22),
            const Text('Analitik (yakında)', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
            const SizedBox(height: 12),

            Container(
              height: 220,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                boxShadow: const [
                  BoxShadow(blurRadius: 18, color: Color(0x14000000), offset: Offset(0, 10)),
                ],
              ),
              child: const Center(
                child: Text(
                  'Analitik grafikleri Firestore bağlanınca gelecek',
                  style: TextStyle(color: Colors.black45),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final double width;
  final String title;
  final String value;
  final IconData icon;
  final LinearGradient gradient;

  const _StatCard({
    required this.width,
    required this.title,
    required this.value,
    required this.icon,
    required this.gradient,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: 120,
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [BoxShadow(blurRadius: 18, color: Color(0x1A000000), offset: Offset(0, 10))],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            CircleAvatar(
              radius: 22, // ✅ ikon alanı büyütüldü
              backgroundColor: const Color(0x22FFFFFF),
              child: Icon(icon, color: Colors.white, size: 26), // ✅ ikon büyütüldü
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 6),
                  Text(value, style: const TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.w900)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ActionCardData {
  final String title;
  final IconData icon;
  final VoidCallback onTap;
  final bool accentBlue;

  _ActionCardData({
    required this.title,
    required this.icon,
    required this.onTap,
    this.accentBlue = false,
  });
}

class _ActionCard extends StatelessWidget {
  final double width;
  final _ActionCardData data;

  const _ActionCard({required this.width, required this.data});

  @override
  Widget build(BuildContext context) {
    final bgIcon = data.accentBlue ? const Color(0xFFE6F0FF) : const Color(0xFFF2EEFF);
    final fgIcon = data.accentBlue ? const Color(0xFF1E6BFF) : Colors.deepPurple;

    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: data.onTap,
        child: Container(
          width: width,
          height: 82,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            boxShadow: const [BoxShadow(blurRadius: 16, color: Color(0x12000000), offset: Offset(0, 10))],
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: 18,
                backgroundColor: bgIcon,
                child: Icon(data.icon, color: fgIcon),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  data.title,
                  style: const TextStyle(fontWeight: FontWeight.w800),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const Icon(Icons.chevron_right_rounded, color: Colors.black45),
            ],
          ),
        ),
      ),
    );
  }
}
