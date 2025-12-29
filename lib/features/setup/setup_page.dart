import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/auth/auth_service.dart';
import '../../core/services/license_service.dart';

class SetupPage extends StatefulWidget {
  const SetupPage({super.key});

  @override
  State<SetupPage> createState() => _SetupPageState();
}

class _SetupPageState extends State<SetupPage> {
  final _serial = TextEditingController();
  final _email = TextEditingController();
  final _pass = TextEditingController();
  final _first = TextEditingController();
  final _last = TextEditingController();
  final _phone = TextEditingController();

  bool _loading = false;
  String? _error;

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
      _error = null;
    });

    try {
      final license = LicenseService();
      await license.validateSerial(_serial.text);

      final auth = AuthService();
      final uid = await auth.createSuperAdmin(
        email: _email.text,
        password: _pass.text,
        firstName: _first.text,
        lastName: _last.text,
        phone: _phone.text,
      );

      await license.markUsed(_serial.text, uid, _email.text.trim());

      if (!mounted) return;
      context.go('/admin');
    } catch (e) {
      setState(() => _error = e.toString().replaceFirst('Exception: ', ''));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('İlk Kurulum (Admin Setup)')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'İlk kurulum için Serial girip Admin hesabı oluşturun.\n'
                  'Demo için Serial: DEMO-LOCAL',
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                TextField(controller: _serial, decoration: const InputDecoration(labelText: 'Serial')),
                const SizedBox(height: 10),
                TextField(controller: _first, decoration: const InputDecoration(labelText: 'Ad')),
                const SizedBox(height: 10),
                TextField(controller: _last, decoration: const InputDecoration(labelText: 'Soyad')),
                const SizedBox(height: 10),
                TextField(controller: _phone, decoration: const InputDecoration(labelText: 'Telefon')),
                const SizedBox(height: 10),
                TextField(controller: _email, decoration: const InputDecoration(labelText: 'E-posta (Admin Login)')),
                const SizedBox(height: 10),
                TextField(controller: _pass, obscureText: true, decoration: const InputDecoration(labelText: 'Şifre')),
                const SizedBox(height: 14),
                if (_error != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Text(_error!, style: const TextStyle(color: Colors.red)),
                  ),
                SizedBox(
                  width: double.infinity,
                  height: 46,
                  child: ElevatedButton(
                    onPressed: _loading ? null : _submit,
                    child: _loading
                        ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2))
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
