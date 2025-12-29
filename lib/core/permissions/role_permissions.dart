import 'permission.dart';

class RolePermissions {
  static const String admin = 'admin';
  static const String coach = 'coach';
  static const String athlete = 'athlete';

  /// Rol › Yetki Haritası
  /// FAZ-2: statik
  /// FAZ-3: admin panel + Firestore ile yönetilebilir
  static const Map<String, Set<String>> map = {
    admin: {
      Permission.viewDashboard,
      Permission.viewPerformance,
      Permission.managePlayers,
      Permission.managePlans,
      Permission.viewAttendance,
      Permission.viewReports,
      Permission.exportData,
      Permission.managePermissions,
    },
    coach: {
      Permission.viewDashboard,
      Permission.viewPerformance,
      Permission.managePlayers,
      Permission.managePlans,
      Permission.viewAttendance,
      Permission.viewReports,
    },
    athlete: {
      Permission.viewDashboard,
      Permission.viewPerformance,
    },
  };
}
