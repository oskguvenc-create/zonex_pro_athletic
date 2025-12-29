import 'package:firebase_auth/firebase_auth.dart';

class LoginController {
  Future<void> login(String email, String password) async {
    await FirebaseAuth.instance.setPersistence(Persistence.LOCAL);

    await FirebaseAuth.instance.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  }
}
