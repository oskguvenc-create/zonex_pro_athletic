import 'package:flutter/material.dart';

class AdminScaffold extends StatelessWidget {
  final String title;
  final bool isAdmin;
  final Widget child;

  /// Navigation callbacks (şimdilik boş bırakabilirsin)
  final VoidCallback? onDashboard;
  final VoidCallback? onPending;
  final VoidCallback? onPlayers;
  final VoidCallback? onTeams;
  final VoidCallback? onReports;
  final VoidCallback? onSettings;
  final VoidCallback? onLogout;

  const AdminScaffold({
    super.key,
    required this.title,
    required this.isAdmin,
    required this.child,
    this.onDashboard,
    this.onPending,
    this.onPlayers,
    this.onTeams,
    this.onReports,
    this.onSettings,
    this.onLogout,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        final isWide = c.maxWidth >= 980;

        return Scaffold(
          backgroundColor: const Color(0xFFF5F6FA),
          drawer: isWide ? null : Drawer(child: _SideBar(isAdmin: isAdmin, onDashboard: onDashboard, onPending: onPending, onPlayers: onPlayers, onTeams: onTeams, onReports: onReports, onSettings: onSettings, onLogout: onLogout)),
          body: Row(
            children: [
              if (isWide)
                SizedBox(
                  width: 260,
                  child: _SideBar(
                    isAdmin: isAdmin,
                    onDashboard: onDashboard,
                    onPending: onPending,
                    onPlayers: onPlayers,
                    onTeams: onTeams,
                    onReports: onReports,
                    onSettings: onSettings,
                    onLogout: onLogout,
                  ),
                ),
              Expanded(
                child: Column(
                  children: [
                    _TopBar(title: title),
                    Expanded(child: child),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _TopBar extends StatelessWidget {
  final String title;
  const _TopBar({required this.title});

  String _two(int n) => n.toString().padLeft(2, '0');

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final hh = _two(now.hour);
    final mm = _two(now.minute);
    final dd = _two(now.day);
    final mo = _two(now.month);
    final yyyy = now.year.toString();

    return Container(
      height: 68,
      padding: const EdgeInsets.symmetric(horizontal: 18),
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [BoxShadow(blurRadius: 18, color: Color(0x14000000), offset: Offset(0, 10))],
      ),
      child: Row(
        children: [
          Builder(
            builder: (context) => IconButton(
              tooltip: 'Menü',
              onPressed: () {
                if (Scaffold.of(context).hasDrawer) {
                  Scaffold.of(context).openDrawer();
                }
              },
              icon: const Icon(Icons.menu_rounded),
            ),
          ),
          const SizedBox(width: 6),
          Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
          const Spacer(),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text('$hh:$mm', style: const TextStyle(fontWeight: FontWeight.w800)),
              const SizedBox(height: 2),
              Text('$dd.$mo.$yyyy', style: const TextStyle(fontSize: 12, color: Colors.black54)),
            ],
          ),
          const SizedBox(width: 12),
          const CircleAvatar(
            radius: 18,
            backgroundColor: Color(0xFFEFE8FF),
            child: Icon(Icons.person_rounded, color: Color(0xFF5B3CE8)),
          ),
        ],
      ),
    );
  }
}

class _SideBar extends StatelessWidget {
  final bool isAdmin;

  final VoidCallback? onDashboard;
  final VoidCallback? onPending;
  final VoidCallback? onPlayers;
  final VoidCallback? onTeams;
  final VoidCallback? onReports;
  final VoidCallback? onSettings;
  final VoidCallback? onLogout;

  const _SideBar({
    required this.isAdmin,
    this.onDashboard,
    this.onPending,
    this.onPlayers,
    this.onTeams,
    this.onReports,
    this.onSettings,
    this.onLogout,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF5B3CE8),
      padding: const EdgeInsets.only(top: 18, bottom: 14),
      child: Column(
        children: [
          const SizedBox(height: 6),
          const Text('ZoneX Pro', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w900)),
          const SizedBox(height: 16),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              children: [
                _NavItem(
                  icon: Icons.dashboard_rounded,
                  label: 'Dashboard',
                  onTap: onDashboard,
                  selected: true,
                ),
                const SizedBox(height: 6),
                if (isAdmin)
                  _NavItem(
                    icon: Icons.hourglass_bottom_rounded,
                    label: 'Bekleyen Kayıtlar',
                    onTap: onPending,
                  ),
                _NavItem(
                  icon: Icons.sports_soccer_rounded,
                  label: 'Sporcular',
                  onTap: onPlayers,
                ),
                _NavItem(
                  icon: Icons.groups_rounded,
                  label: 'Takımlar',
                  onTap: onTeams,
                ),
                _NavItem(
                  icon: Icons.bar_chart_rounded,
                  label: 'Raporlar',
                  onTap: onReports,
                ),
                if (isAdmin)
                  _NavItem(
                    icon: Icons.settings_rounded,
                    label: 'Ayarlar',
                    onTap: onSettings,
                  ),
              ],
            ),
          ),
          const Divider(color: Color(0x33FFFFFF), height: 18),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: _NavItem(
              icon: Icons.logout_rounded,
              label: 'Çıkış Yap',
              onTap: onLogout,
              danger: true,
            ),
          ),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback? onTap;
  final bool selected;
  final bool danger;

  const _NavItem({
    required this.icon,
    required this.label,
    this.onTap,
    this.selected = false,
    this.danger = false,
  });

  @override
  Widget build(BuildContext context) {
    final bg = selected ? const Color(0x26FFFFFF) : Colors.transparent;
    final fg = danger ? const Color(0xFFFFD3D3) : Colors.white;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            children: [
              Icon(icon, color: fg),
              const SizedBox(width: 10),
              Text(label, style: TextStyle(color: fg, fontWeight: FontWeight.w700)),
            ],
          ),
        ),
      ),
    );
  }
}



