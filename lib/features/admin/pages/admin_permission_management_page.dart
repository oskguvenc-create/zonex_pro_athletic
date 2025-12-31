import 'package:flutter/material.dart';

import '../../../core/permissions/permission.dart';
import '../../../core/permissions/role_permissions.dart';

/// FAZ 3.4 — Admin Permission Management Page
/// --------------------------------------
/// ?? UI ONLY
/// ? Firestore yok
/// ? Gerçek yetki deðiþimi yok
/// ? Local state (simülasyon)
class AdminPermissionManagementPage extends StatefulWidget {
  const AdminPermissionManagementPage({super.key});

  @override
  State<AdminPermissionManagementPage> createState() =>
      _AdminPermissionManagementPageState();
}

class _AdminPermissionManagementPageState
    extends State<AdminPermissionManagementPage> {
  String _selectedRole = RolePermissions.coach;

  late Map<String, bool> _permissionsState;

  @override
  void initState() {
    super.initState();
    _loadRole(_selectedRole);
  }

  void _loadRole(String role) {
    final rolePerms = RolePermissions.map[role] ?? <String>{};

    _permissionsState = {
      for (final p in Permission.all) p: rolePerms.contains(p),
    };
  }

  void _selectRole(String role) {
    setState(() {
      _selectedRole = role;
      _loadRole(role);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin • Yetki Yönetimi'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildRolePanel(),
            const SizedBox(width: 24),
            Expanded(child: _buildPermissionPanel()),
          ],
        ),
      ),
    );
  }

  // -------------------------
  // LEFT — ROLE SELECTION
  // -------------------------
  Widget _buildRolePanel() {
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
      onTap: () => _selectRole(role),
    );
  }

  // -------------------------
  // RIGHT — PERMISSIONS
  // -------------------------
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
            const SizedBox(height: 8),
            const Text(
              'Bu ekran FAZ 3 kapsamýnda sadece görsel ve deneme amaçlýdýr.\n'
              'Gerçek kayýt FAZ 4’te yapýlacaktýr.',
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView(
                children:
                    Permission.all.map(_permissionSwitch).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _permissionSwitch(String permission) {
    return SwitchListTile(
      title: Text(_label(permission)),
      subtitle: Text(permission),
      value: _permissionsState[permission] ?? false,
      onChanged: (value) {
        setState(() {
          _permissionsState[permission] = value;
        });
      },
    );
  }

  // -------------------------
  // LABELS
  // -------------------------
  String _label(String permission) {
    switch (permission) {
      case Permission.viewDashboard:
        return 'Dashboard eriþimi';
      case Permission.viewPerformance:
        return 'Performance eriþimi';
      case Permission.managePlayers:
        return 'Sporcu yönetimi';
      case Permission.managePlans:
        return 'Antrenman planlarý';
      case Permission.viewAttendance:
        return 'Devam / Devamsýzlýk';
      case Permission.viewReports:
        return 'Rapor görüntüleme';
      case Permission.exportData:
        return 'Veri dýþa aktarma';
      case Permission.managePermissions:
        return 'Yetki yönetimi';
      default:
        return permission;
    }
  }
}
