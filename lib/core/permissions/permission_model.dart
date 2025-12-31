class Roles {
  static const String admin = 'admin';
  static const String coach = 'coach';
  static const String athlete = 'athlete';
}

class Permissions {
  // Core
  static const String viewDashboard = 'view_dashboard';
  static const String viewPerformance = 'view_performance';

  // Modules / actions
  static const String managePlayers = 'manage_players';
  static const String viewAttendance = 'view_attendance';
  static const String managePlans = 'manage_plans';
  static const String viewReports = 'view_reports';
  static const String exportData = 'export_data';
  static const String managePermissions = 'manage_permissions';

  static const List<String> all = [
    viewDashboard,
    viewPerformance,
    managePlayers,
    viewAttendance,
    managePlans,
    viewReports,
    exportData,
    managePermissions,
  ];
}
