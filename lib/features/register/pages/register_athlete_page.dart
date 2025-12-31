import 'package:flutter/material.dart';
import '../controllers/register_controller.dart';
import '../controllers/register_firestore_service.dart';
import 'register_success_page.dart';

class RegisterAthletePage extends StatefulWidget {
  const RegisterAthletePage({super.key});

  @override
  State<RegisterAthletePage> createState() => _RegisterAthletePageState();
}

class _RegisterAthletePageState extends State<RegisterAthletePage> {
  final controller = RegisterController();
  final service = RegisterFirestoreService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sporcu Kayýt Formu')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(decoration: const InputDecoration(labelText: 'Ad'), onChanged: controller.setFirstName),
            TextField(decoration: const InputDecoration(labelText: 'Soyad'), onChanged: controller.setLastName),
            TextField(decoration: const InputDecoration(labelText: 'Telefon'), onChanged: controller.setPhone),
            TextField(decoration: const InputDecoration(labelText: 'E-mail'), onChanged: controller.setEmail),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              decoration: const InputDecoration(labelText: 'Takým'),
              items: const [
                DropdownMenuItem(value: 'team_a', child: Text('Takým A')),
                DropdownMenuItem(value: 'team_b', child: Text('Takým B')),
              ],
              onChanged: (v) => controller.setTeam(v ?? ''),
            ),
            DropdownButtonFormField<String>(
              decoration: const InputDecoration(labelText: 'Mevki'),
              items: const [
                DropdownMenuItem(value: 'GK', child: Text('Kaleci')),
                DropdownMenuItem(value: 'DEF', child: Text('Defans')),
                DropdownMenuItem(value: 'MID', child: Text('Orta Saha')),
                DropdownMenuItem(value: 'FWD', child: Text('Forvet')),
              ],
              onChanged: (v) => controller.setPosition(v ?? ''),
            ),
            DropdownButtonFormField<String>(
              decoration: const InputDecoration(labelText: 'Kullandýðý Ayak'),
              items: const [
                DropdownMenuItem(value: 'right', child: Text('Sað')),
                DropdownMenuItem(value: 'left', child: Text('Sol')),
              ],
              onChanged: (v) => controller.setFoot(v ?? ''),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () async {
                await service.submitAthlete(
                  firstName: controller.firstName,
                  lastName: controller.lastName,
                  phone: controller.phone,
                  email: controller.email,
                  teamId: controller.teamId,
                  position: controller.position,
                  foot: controller.foot,
                );

                if (!mounted) return;
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const RegisterSuccessPage()),
                );
              },
              child: const Text('Kaydý Gönder'),
            ),
          ],
        ),
      ),
    );
  }
}
