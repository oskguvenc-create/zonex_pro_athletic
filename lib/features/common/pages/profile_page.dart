import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profil')),
      body: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Profil Bilgileri',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 24),
            TextField(decoration: const InputDecoration(labelText: 'Ad')),
            TextField(decoration: const InputDecoration(labelText: 'Soyad')),
            TextField(decoration: const InputDecoration(labelText: 'Telefon')),
            TextField(decoration: const InputDecoration(labelText: 'Email')),
            const SizedBox(height: 24),
            ElevatedButton(onPressed: () {}, child: const Text('Kaydet'))
          ],
        ),
      ),
    );
  }
}
