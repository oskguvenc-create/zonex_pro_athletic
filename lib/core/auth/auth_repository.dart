import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'app_user.dart';

class AuthRepository {
  final FirebaseAuth _auth;
  final FirebaseFirestore _db;

  AuthRepository({
    FirebaseAuth? auth,
    FirebaseFirestore? db,
  })  : _auth = auth ?? FirebaseAuth.instance,
        _db = db ?? FirebaseFirestore.instance;

  Stream<User?> authStateChanges() => _auth.authStateChanges();

  Future<void> signOut() => _auth.signOut();

  /// Demo giriş (email/password) - UI hazır olana kadar.
  Future<UserCredential> signInWithEmailPassword({
    required String email,
    required String password,
  }) async {
    return _auth.signInWithEmailAndPassword(email: email, password: password);
  }

  /// Demo kayıt (email/password)
  Future<UserCredential> registerWithEmailPassword({
    required String email,
    required String password,
  }) async {
    return _auth.createUserWithEmailAndPassword(email: email, password: password);
  }

  /// Firestore: users/{uid}
  Future<AppUser> ensureUserDoc(User firebaseUser) async {
    final ref = _db.collection('users').doc(firebaseUser.uid);
    final snap = await ref.get();

    if (!snap.exists) {
      // İlk girişte minimum kullanıcı kaydı (role=athlete, status=pending)
      await ref.set({
        'uid': firebaseUser.uid,
        'email': firebaseUser.email,
        'role': 'athlete',
        'status': 'pending',
        'teamIds': <String>[],
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      });
      return AppUser(
        uid: firebaseUser.uid,
        email: firebaseUser.email,
        role: UserRole.athlete,
        status: UserStatus.pending,
        teamIds: const [],
      );
    }

    final data = snap.data() as Map<String, dynamic>;
    return AppUser(
      uid: firebaseUser.uid,
      email: (data['email'] as String?) ?? firebaseUser.email,
      role: AppUser.roleFromString(data['role'] as String?),
      status: AppUser.statusFromString(data['status'] as String?),
      teamIds: ((data['teamIds'] as List?) ?? const []).map((e) => e.toString()).toList(),
    );
  }

  Future<AppUser?> getProfileForCurrentUser() async {
    final u = _auth.currentUser;
    if (u == null) return null;
    return ensureUserDoc(u);
  }
}
