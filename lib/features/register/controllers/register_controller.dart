import 'package:flutter/material.dart';

class RegisterController extends ChangeNotifier {
  String firstName = '';
  String lastName = '';
  String phone = '';
  String email = '';

  String teamId = '';
  String position = '';
  String foot = '';

  String duty = ''; // ?? EKLENDÝ

  void setFirstName(String v) { firstName = v; notifyListeners(); }
  void setLastName(String v) { lastName = v; notifyListeners(); }
  void setPhone(String v) { phone = v; notifyListeners(); }
  void setEmail(String v) { email = v; notifyListeners(); }

  void setTeam(String v) { teamId = v; notifyListeners(); }
  void setPosition(String v) { position = v; notifyListeners(); }
  void setFoot(String v) { foot = v; notifyListeners(); }
}
