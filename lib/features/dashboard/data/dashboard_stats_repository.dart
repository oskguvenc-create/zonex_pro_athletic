import "package:cloud_firestore/cloud_firestore.dart";
import "../domain/dashboard_stats.dart";

/// Non-breaking stats repository.
/// - Admin: all system
/// - Coach: only allowed teams (pass teamIds)
///
/// If your Firestore schema differs, update only the constants below.
/// Until then, it safely returns zeros without crashing UI.
class DashboardStatsRepository {
  DashboardStatsRepository({FirebaseFirestore? firestore})
      : _db = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _db;

  // --------- Firestore schema assumptions (SAFE DEFAULTS) ----------
  // Collections
  static const String colUsers = "users";
  static const String colTeams = "teams";

  // Fields on users docs
  static const String fieldRole = "role"; // "admin" | "coach" | "athlete"
  static const String fieldStatus = "status"; // "active" | "pending" | ...
  static const String fieldTeamId = "teamId"; // athlete/coach scope

  // Values
  static const String roleCoach = "coach";
  static const String roleAthlete = "athlete";
  static const String statusPending = "pending";

  /// Fetch stats once (useful for FutureBuilder or periodic refresh).
  Future<DashboardStats> fetchOnce({
    required bool isAdmin,
    List<String> coachTeamIds = const [],
  }) async {
    try {
      final pending = await _countPendingUsers(isAdmin: isAdmin, coachTeamIds: coachTeamIds);
      final athletes = await _countUsersByRole(
        role: roleAthlete,
        isAdmin: isAdmin,
        coachTeamIds: coachTeamIds,
      );
      final coaches = await _countUsersByRole(
        role: roleCoach,
        isAdmin: isAdmin,
        coachTeamIds: coachTeamIds,
      );
      final teams = await _countTeams(isAdmin: isAdmin, coachTeamIds: coachTeamIds);

      return DashboardStats(
        pendingRegistrations: pending,
        athletes: athletes,
        coaches: coaches,
        teams: teams,
      );
    } catch (_) {
      // Never break dashboard
      return DashboardStats.empty;
    }
  }

  // ---------------- Private helpers ----------------

  Future<int> _countPendingUsers({
    required bool isAdmin,
    required List<String> coachTeamIds,
  }) async {
    Query<Map<String, dynamic>> q =
        _db.collection(colUsers).where(fieldStatus, isEqualTo: statusPending);

    // If coach scope provided, filter pending users by team scope.
    if (!isAdmin && coachTeamIds.isNotEmpty) {
      q = q.where(fieldTeamId, whereIn: _safeWhereIn(coachTeamIds));
    }

    return _safeCount(q);
    }

  Future<int> _countUsersByRole({
    required String role,
    required bool isAdmin,
    required List<String> coachTeamIds,
  }) async {
    Query<Map<String, dynamic>> q =
        _db.collection(colUsers).where(fieldRole, isEqualTo: role);

    if (!isAdmin && coachTeamIds.isNotEmpty) {
      q = q.where(fieldTeamId, whereIn: _safeWhereIn(coachTeamIds));
    }

    return _safeCount(q);
  }

  Future<int> _countTeams({
    required bool isAdmin,
    required List<String> coachTeamIds,
  }) async {
    // Teams collection might not map 1:1 with coachTeamIds.
    // For safety: if coach scope exists, count only those IDs by doc fetch.
    if (!isAdmin && coachTeamIds.isNotEmpty) {
      int count = 0;
      for (final id in coachTeamIds) {
        final doc = await _db.collection(colTeams).doc(id).get();
        if (doc.exists) count++;
      }
      return count;
    }

    return _safeCount(_db.collection(colTeams));
  }

  /// Firestore whereIn limit is 30. We keep it safe and non-breaking.
  List<String> _safeWhereIn(List<String> ids) {
    if (ids.isEmpty) return const [];
    if (ids.length <= 30) return ids;
    return ids.take(30).toList();
  }

  Future<int> _safeCount(Query<Map<String, dynamic>> query) async {
    try {
      // Prefer count() aggregation when available.
      final agg = await query.count().get();
      return agg.count;
    } catch (_) {
      // Fallback: get docs count (slower but safe).
      final snap = await query.get();
      return snap.size;
    }
  }
}
