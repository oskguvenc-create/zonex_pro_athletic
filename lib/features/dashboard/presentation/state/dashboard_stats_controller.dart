import "dart:async";
import "package:flutter/foundation.dart";
import "../../data/dashboard_stats_repository.dart";
import "../../domain/dashboard_stats.dart";

/// Non-breaking controller:
/// - Does NOT touch routing / GatePage / existing scaffold.
/// - You can plug it into current Admin/Coach dashboard without breaking UI.
/// - Auto refreshes every 30s (safe), can be changed later.
class DashboardStatsController extends ChangeNotifier {
  DashboardStatsController({
    required DashboardStatsRepository repo,
    required bool isAdmin,
    required List<String> coachTeamIds,
    Duration refreshInterval = const Duration(seconds: 30),
  })  : _repo = repo,
        _isAdmin = isAdmin,
        _coachTeamIds = coachTeamIds,
        _refreshInterval = refreshInterval {
    _start();
  }

  final DashboardStatsRepository _repo;
  final bool _isAdmin;
  final List<String> _coachTeamIds;
  final Duration _refreshInterval;

  DashboardStats _stats = DashboardStats.empty;
  DashboardStats get stats => _stats;

  bool _isLoading = true;
  bool get isLoading => _isLoading;

  Timer? _timer;
  bool _disposed = false;

  Future<void> refresh() async {
    if (_disposed) return;
    _isLoading = true;
    notifyListeners();

    final s = await _repo.fetchOnce(
      isAdmin: _isAdmin,
      coachTeamIds: _coachTeamIds,
    );

    if (_disposed) return;
    _stats = s;
    _isLoading = false;
    notifyListeners();
  }

  void _start() {
    // First pull
    unawaited(refresh());

    // Periodic refresh (safe, non-breaking)
    _timer?.cancel();
    _timer = Timer.periodic(_refreshInterval, (_) {
      unawaited(refresh());
    });
  }

  @override
  void dispose() {
    _disposed = true;
    _timer?.cancel();
    super.dispose();
  }
}
