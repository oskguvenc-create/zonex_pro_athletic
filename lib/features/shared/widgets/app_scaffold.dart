import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AppScaffold extends StatelessWidget {
  final Widget body;
  final String title;

  const AppScaffold({
    super.key,
    required this.body,
    required this.title,
  });

  static const Color _bgDark = Color(0xFF0F172A);
  static const Color _bgDarkSoft = Color(0xFF1E293B);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          Container(
            width: 220,
            color: _bgDark,
            child: Column(
              children: [
                const SizedBox(height: 32),

                Column(
                  children: [
                    RichText(
                      text: const TextSpan(
                        style: TextStyle(
                          fontSize: 26,
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                        ),
                        children: [
                          TextSpan(text: 'Zone'),
                          TextSpan(
                            text: 'X',
                            style: TextStyle(
                              color: Color(0xFF38BDF8),
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          TextSpan(
                            text: ' PRO',
                            style: TextStyle(fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'ATHLETIC',
                      style: TextStyle(
                        color: Colors.white60,
                        fontSize: 11,
                        letterSpacing: 2,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 36),

                _NavItem(
                  icon: Icons.dashboard,
                  label: 'Admin Dashboard',
                  active: false,
                  onTap: () => context.go('/admin'),
                ),
                _NavItem(
                  icon: Icons.flash_on,
                  label: 'Performance',
                  active: true,
                  onTap: () => context.go('/performance'),
                ),

                const Spacer(),

                Padding(
                  padding: const EdgeInsets.all(14),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      color: _bgDarkSoft,
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.power_settings_new, color: Colors.redAccent),
                        SizedBox(width: 10),
                        Text('Çıkış Yap', style: TextStyle(color: Colors.white)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: Column(
              children: [
                Container(
                  height: 64,
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  color: _bgDark,
                  child: Row(
                    children: const [
                      Text(
                        'Performance Dashboard',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Spacer(),
                      CircleAvatar(
                        radius: 18,
                        backgroundColor: Color(0xFF334155),
                        child: Icon(Icons.person, color: Colors.white),
                      ),
                    ],
                  ),
                ),
                Expanded(child: body),
              ],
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
  final bool active;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.onTap,
    this.active = false,
  });

  static const Color _activeBg = Color(0xFF1E293B);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: active ? _activeBg : Colors.transparent,
          ),
          child: Row(
            children: [
              Icon(icon, color: Colors.white, size: 20),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  label,
                  style: const TextStyle(color: Colors.white, fontSize: 13),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
