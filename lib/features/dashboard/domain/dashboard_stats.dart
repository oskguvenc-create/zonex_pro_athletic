class DashboardStats {
  const DashboardStats({
    required this.pendingRegistrations,
    required this.athletes,
    required this.coaches,
    required this.teams,
  });

  final int pendingRegistrations;
  final int athletes;
  final int coaches;
  final int teams;

  static const empty = DashboardStats(
    pendingRegistrations: 0,
    athletes: 0,
    coaches: 0,
    teams: 0,
  );

  DashboardStats copyWith({
    int? pendingRegistrations,
    int? athletes,
    int? coaches,
    int? teams,
  }) {
    return DashboardStats(
      pendingRegistrations: pendingRegistrations ?? this.pendingRegistrations,
      athletes: athletes ?? this.athletes,
      coaches: coaches ?? this.coaches,
      teams: teams ?? this.teams,
    );
  }
}
