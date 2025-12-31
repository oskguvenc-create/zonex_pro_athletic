import 'permission.dart';

const Map<String, List<Permission>> rolePermissions = {
  'admin': Permission.values,
  'coach': [
    Permission.viewDashboard,
    Permission.viewPerformance,
    Permission.viewAttendance,
    Permission.managePlayers,
    Permission.exportData,
  ],
};
