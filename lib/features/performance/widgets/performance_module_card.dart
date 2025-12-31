import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../common/role_guard.dart';

class PerformanceModuleCard extends StatefulWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color iconColor;
  final String route;
  final UserRole userRole;
  final List<UserRole> allowedRoles;

  const PerformanceModuleCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.iconColor,
    required this.route,
    required this.userRole,
    required this.allowedRoles,
  });

  @override
  State<PerformanceModuleCard> createState() => _PerformanceModuleCardState();
}

class _PerformanceModuleCardState extends State<PerformanceModuleCard> {
  bool hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => hover = true),
      onExit: (_) => setState(() => hover = false),
      child: GestureDetector(
        onTap: () {
          if (RoleGuard.canAccess(
            role: widget.userRole,
            allowed: widget.allowedRoles,
          )) {
            context.go(widget.route);
          } else {
            RoleGuard.showNoAccess(context);
          }
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            color: const Color(0xFF141A2E),
            boxShadow: [
              if (hover)
                BoxShadow(
                  color: Colors.blueAccent.withOpacity(0.6),
                  blurRadius: 18,
                  spreadRadius: 1,
                ),
            ],
            border: hover
                ? Border.all(color: Colors.blueAccent, width: 1.5)
                : null,
          ),
          padding: const EdgeInsets.all(20),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(widget.icon, color: widget.iconColor, size: 34),
                const SizedBox(height: 12),
                Text(
                  widget.title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  widget.subtitle,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.6),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
