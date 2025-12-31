import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:go_router/go_router.dart';
import '../../../core/services/license_service.dart';

class AdminSetupPage extends StatefulWidget {
  const AdminSetupPage({super.key});

  @override
  State<AdminSetupPage> createState() => _AdminSetupPageState();
}

class _AdminSetupPageState extends State<AdminSetupPage> {
  final _serial = TextEditingController();
  final _email = TextEditingController();
  final _pass = TextEditingController();
  final _first = TextEditingController();
  final _last = TextEditingController();
  final _phone = TextEditingController();

  bool _loading = false;
  String? _err;

  @override
  void dispose() {
    _serial.dispose();
    _email.dispose();
    _pass.dispose();
    _first.dispose();
    _last.dispose();
    _phone.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    setState(() {
      _loading = true;
      _err = null;
    });

    try {
      await LicenseService().activateAndCreateMasterAdmin(
        serial: _serial.text,
        email: _email.text,
        password: _pass.text,
        firstName: _first.text,
        lastName: _last.text,
        phone: _phone.text,
      );

      // createUser ile zaten login olunur, app'e git
      if (mounted) context.go('/app');
    } catch (e) {
      setState(() => _err = e.toString().replaceFirst('Exception: ', ''));
      // Eğer auth user oluştu ama Firestore transaction patladıysa:
      // kullanıcı auth'ta kalır. Bu durumda signOut yapalım.
      await FirebaseAuth.instance.signOut();
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('İlk Kurulum (Admin)')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: _serial,
                  decoration: const InputDecoration(labelText: 'Serial No'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _first,
                  decoration: const InputDecoration(labelText: 'Ad'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _last,
                  decoration: const InputDecoration(labelText: 'Soyad'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _phone,
                  decoration: const InputDecoration(labelText: 'Telefon'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _email,
                  decoration: const InputDecoration(labelText: 'E-posta (Admin Login)'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _pass,
                  obscureText: true,
                  decoration: const InputDecoration(labelText: 'Şifre'),
                ),
                const SizedBox(height: 14),
                if (_err != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Text(_err!, style: const TextStyle(color: Colors.red)),
                  ),
                SizedBox(
                  width: double.infinity,
                  height: 46,
                  child: ElevatedButton(
                    onPressed: _loading ? null : _submit,
                    child: _loading
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Text('Kurulumu Tamamla'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
