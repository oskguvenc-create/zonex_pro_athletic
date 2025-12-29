import 'permission_model.dart';

class PermissionService {
  static final PermissionService _instance = PermissionService._internal();
  factory PermissionService() => _instance;
  PermissionService._internal();

  final Map<String, Permission> _permissions = {};

  void loadPermissions(Map<String, dynamic> data) {
    _permissions.clear();
    data.forEach((key, value) {
      _permissions[key] = Permission.fromMap(value);
    });
  }

  Permission permissionOf(String module) {
    return _permissions[module] ?? Permission.none();
  }

  bool canView(String module) => permissionOf(module).view;
  bool canEdit(String module) => permissionOf(module).edit;
  bool canExport(String module) => permissionOf(module).export;
}
