import 'package:flutter/material.dart';
import '../widgets/role_card.dart';
import 'register_athlete_page.dart';
import 'register_coach_page.dart';

class RegisterLandingPage extends StatelessWidget {
  const RegisterLandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'KayÄ±t TÃ¼rÃ¼nÃ¼ SeÃ§',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                RoleCard(
                  title: 'Sporcu',
                  icon: Icons.directions_run,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const RegisterAthletePage(),
                      ),
                    );
                  },
                ),
                const SizedBox(width: 24),
                RoleCard(
                  title: 'AntrenÃ¶r',
                  icon: Icons.school,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const RegisterCoachPage(),
                      ),
                    );
                  },
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
