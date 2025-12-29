import 'package:flutter/material.dart';

class UserRoleProvider extends ChangeNotifier {
  String _role = 'coach';

  String get role => _role;

  bool get isAdmin => _role == 'admin';
  bool get isCoach => _role == 'coach';

  void setRole(String newRole) {
    _role = newRole;
    notifyListeners();
  }
}
