import 'package:cloud_firestore/cloud_firestore.dart';

class PermissionRepository {
  PermissionRepository._internal();

  static final PermissionRepository instance =
      PermissionRepository._internal();

  final _db = FirebaseFirestore.instance;

  Future<Set<String>> fetchPermissionsForRole(String role) async {
    final doc =
        await _db.collection('role_permissions').doc(role).get();

    if (!doc.exists) return <String>{};

    final data = doc.data();
    if (data == null || data['permissions'] == null) {
      return <String>{};
    }

    return Set<String>.from(data['permissions'] as List);
  }

  Future<void> savePermissionsForRole(
    String role,
    Set<String> permissions,
  ) async {
    await _db.collection('role_permissions').doc(role).set({
      'permissions': permissions.toList(),
    });
  }
}
