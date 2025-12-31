import 'package:flutter/material.dart';

import '../../../core/permissions/permission.dart';
import '../../../core/permissions/role_permissions.dart';

/// FAZ 2.6 — Admin Permission Page
/// --------------------------------------
/// - Sadece UI + local state
/// - Firestore YOK
/// - Gerçek yetki deðiþimi YOK
/// - FAZ-3'e hazýr yapý
class AdminPermissionPage extends StatefulWidget {
  const AdminPermissionPage({super.key});

  @override
  State<AdminPermissionPage> createState() => _AdminPermissionPageState();
}

class _AdminPermissionPageState extends State<AdminPermissionPage> {
  /// Seçili rol
  String _selectedRole = RolePermissions.coach;

  /// Local permission state (simülasyon)
  late Map<String, bool> _localPermissions;

  @override
  void initState() {
    super.initState();
    _loadPermissionsForRole(_selectedRole);
  }

  void _loadPermissionsForRole(String role) {
    final rolePerms = RolePermissions.map[role] ?? <String>{};

    _localPermissions = {
      for (final p in Permission.all) p: rolePerms.contains(p),
    };
  }

  void _onRoleSelected(String role) {
    setState(() {
      _selectedRole = role;
      _loadPermissionsForRole(role);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Ayarlarý • Roller & Yetkiler'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildRoleList(),
            const SizedBox(width: 24),
            Expanded(child: _buildPermissionPanel()),
          ],
        ),
      ),
    );
  }

  // -----------------------------
  // LEFT: ROLE LIST
  // -----------------------------
  Widget _buildRoleList() {
    return SizedBox(
      width: 260,
      child: Card(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'Roller',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            const Divider(height: 1),
            _roleTile(RolePermissions.admin, 'Admin'),
            _roleTile(RolePermissions.coach, 'Coach'),
            _roleTile(RolePermissions.athlete, 'Athlete'),
          ],
        ),
      ),
    );
  }

  Widget _roleTile(String role, String label) {
    final selected = _selectedRole == role;

    return ListTile(
      selected: selected,
      title: Text(label),
      trailing: selected ? const Icon(Icons.check) : null,
      onTap: () => _onRoleSelected(role),
    );
  }

  // -----------------------------
  // RIGHT: PERMISSION TOGGLES
  // -----------------------------
  Widget _buildPermissionPanel() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Yetkiler • ',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Bu ayarlar sadece simülasyondur.\n'
              'FAZ-3’te kalýcý hale getirilecektir.',
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView(
                children: Permission.all.map(_permissionToggle).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _permissionToggle(String permission) {
    return SwitchListTile(
      title: Text(_permissionLabel(permission)),
      subtitle: Text(permission),
      value: _localPermissions[permission] ?? false,
      onChanged: (value) {
        setState(() {
          _localPermissions[permission] = value;
        });
      },
    );
  }

  // -----------------------------
  // HUMAN FRIENDLY LABELS
  // -----------------------------
  String _permissionLabel(String permission) {
    switch (permission) {
      case Permission.viewDashboard:
        return 'Dashboard eriþimi';
      case Permission.viewPerformance:
        return 'Performance ekraný';
      case Permission.managePlayers:
        return 'Sporcu yönetimi';
      case Permission.managePlans:
        return 'Antrenman planlarý';
      case Permission.viewAttendance:
        return 'Devam / devamsýzlýk';
      case Permission.viewReports:
        return 'Raporlarý görüntüleme';
      case Permission.exportData:
        return 'Veri dýþa aktarma (Export)';
      case Permission.managePermissions:
        return 'Yetki yönetimi';
      default:
        return permission;
    }
  }
}
