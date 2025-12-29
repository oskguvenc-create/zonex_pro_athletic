import '../models/hydration_team.dart';
import '../models/hydration_athlete.dart';

enum UserRole { admin, coach }

class HydrationAccessScope {
  final UserRole role;
  final List<HydrationTeam> teams;
  final List<HydrationAthlete> athletes;

  const HydrationAccessScope({
    required this.role,
    required this.teams,
    required this.athletes,
  });

  List<HydrationAthlete> athletesForTeam(String teamId) {
    if (teamId == 'all') return athletes;
    return athletes.where((a) => a.teamId == teamId).toList();
    }

  HydrationTeam? teamById(String id) {
    try {
      return teams.firstWhere((t) => t.id == id);
    } catch (_) {
      return null;
    }
  }
}

/// TODO (Faz-3): Burayı FirebaseAuth + Firestore role/claims ile bağlayacağız.
/// Şimdilik: role = admin varsayılan.
/// Coach senaryosu için mock yetkili takım listesi var.
class HydrationAccessService {
  static Future<HydrationAccessScope> load() async {
    // Simülasyon gecikmesi
    await Future<void>.delayed(const Duration(milliseconds: 120));

    // ✅ ŞİMDİLİK: Admin varsayalım
    final role = _mockCurrentRole();

    final allTeams = <HydrationTeam>[
      const HydrationTeam(id: 'all', name: 'Tüm Takımlar'),
      const HydrationTeam(id: 'u11', name: 'U11'),
      const HydrationTeam(id: 'u12', name: 'U12'),
      const HydrationTeam(id: 'u13', name: 'U13'),
      const HydrationTeam(id: 'u14', name: 'U14'),
      const HydrationTeam(id: 'u15', name: 'U15'),
      const HydrationTeam(id: 'u16', name: 'U16'),
      const HydrationTeam(id: 'u17', name: 'U17'),
      const HydrationTeam(id: 'u19', name: 'U19'),
      const HydrationTeam(id: 'a', name: 'A Takım'),
    ];

    // Test atlet havuzu (athlete modülü bitince Firestore’dan gelecek)
    final allAthletes = <HydrationAthlete>[
      const HydrationAthlete(id: 'athlete_001', name: 'Player One', teamId: 'u11'),
      const HydrationAthlete(id: 'athlete_002', name: 'Player Two', teamId: 'u11'),
      const HydrationAthlete(id: 'athlete_003', name: 'Ahmet Tümay', teamId: 'u12'),
      const HydrationAthlete(id: 'athlete_004', name: 'Mehmet Kaya', teamId: 'u13'),
      const HydrationAthlete(id: 'athlete_005', name: 'Can Demir', teamId: 'u14'),
      const HydrationAthlete(id: 'athlete_006', name: 'Mert Aslan', teamId: 'a'),
    ];

    if (role == UserRole.admin) {
      return HydrationAccessScope(role: role, teams: allTeams, athletes: allAthletes);
    }

    // Coach mock: sadece u11 ve u12 yetkili
    const coachAllowed = <String>{'u11', 'u12'};
    final coachTeams = allTeams.where((t) => t.id == 'all' || coachAllowed.contains(t.id)).toList();
    final coachAthletes = allAthletes.where((a) => coachAllowed.contains(a.teamId)).toList();

    return HydrationAccessScope(role: role, teams: coachTeams, athletes: coachAthletes);
  }

  static UserRole _mockCurrentRole() {
    // TODO: FirebaseAuth claims / users.role alanı ile gerçek role döndür.
    return UserRole.admin;

    // Coach test etmek için:
    // return UserRole.coach;
  }
}
