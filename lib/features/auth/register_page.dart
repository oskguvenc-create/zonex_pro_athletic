import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  String role = 'athlete';

  final firstName = TextEditingController();
  final lastName = TextEditingController();
  final phone = TextEditingController();
  final email = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Kayýt Ol')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            DropdownButtonFormField(
              value: role,
              items: const [
                DropdownMenuItem(value: 'athlete', child: Text('Sporcu')),
                DropdownMenuItem(value: 'coach', child: Text('Antrenör')),
              ],
              onChanged: (v) => setState(() => role = v!),
              decoration: const InputDecoration(labelText: 'Rol'),
            ),
            const SizedBox(height: 12),
            TextField(controller: firstName, decoration: const InputDecoration(labelText: 'Ad')),
            TextField(controller: lastName, decoration: const InputDecoration(labelText: 'Soyad')),
            TextField(controller: phone, decoration: const InputDecoration(labelText: 'Telefon')),
            TextField(controller: email, decoration: const InputDecoration(labelText: 'Email')),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: submit,
              child: const Text('Kaydý Gönder'),
            )
          ],
        ),
      ),
    );
  }

  Future<void> submit() async {
    await FirebaseFirestore.instance.collection('pending_registrations').add({
      'role': role,
      'personal': {
        'firstName': firstName.text,
        'lastName': lastName.text,
        'phone': phone.text,
        'email': email.text,
      },
      'createdAt': FieldValue.serverTimestamp(),
      'status': 'pending',
    });

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Kayýt admin onayýna gönderildi')),
      );
      Navigator.pop(context);
    }
  }
}
