import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'app_user.dart';
import 'auth_repository.dart';

class AuthController extends ChangeNotifier {
  final AuthRepository repo;

  User? firebaseUser;
  AppUser? profile;

  StreamSubscription<User?>? _sub;
  bool isLoading = true;

  AuthController({required this.repo}) {
    _sub = repo.authStateChanges().listen((u) async {
      firebaseUser = u;
      isLoading = true;
      notifyListeners();

      if (u == null) {
        profile = null;
        isLoading = false;
        notifyListeners();
        return;
      }

      profile = await repo.ensureUserDoc(u);
      isLoading = false;
      notifyListeners();
    });
  }

  bool get isSignedIn => firebaseUser != null;

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }

  Future<void> signOut() => repo.signOut();

  Future<void> demoLogin(String email, String password) async {
    await repo.signInWithEmailPassword(email: email, password: password);
  }

  Future<void> demoRegister(String email, String password) async {
    await repo.registerWithEmailPassword(email: email, password: password);
  }
}
