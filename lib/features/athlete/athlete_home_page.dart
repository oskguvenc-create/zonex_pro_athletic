import 'package:flutter/material.dart';
import '../../core/auth/auth_controller.dart';

class AthleteHomePage extends StatelessWidget {
  final AuthController auth;
  const AthleteHomePage({super.key, required this.auth});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: const Text('Athlete Home'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(onPressed: auth.signOut, icon: const Icon(Icons.logout)),
        ],
      ),
      body: const Center(
        child: Text('Athlete mobile-first ekranlarý burada baþlayacak (Hydration/Sleep/RPE giriþ).'),
      ),
    );
  }
}
