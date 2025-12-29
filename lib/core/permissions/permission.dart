class Permission {
  // Dashboard & core views
  static const String viewDashboard = 'view_dashboard';
  static const String viewPerformance = 'view_performance';

  // Player & planning
  static const String managePlayers = 'manage_players';
  static const String managePlans = 'manage_plans';

  // Attendance & reports
  static const String viewAttendance = 'view_attendance';
  static const String viewReports = 'view_reports';
  static const String exportData = 'export_data';

  // System
  static const String managePermissions = 'manage_permissions';

  static const List<String> all = [
    viewDashboard,
    viewPerformance,
    managePlayers,
    managePlans,
    viewAttendance,
    viewReports,
    exportData,
    managePermissions,
  ];
}
