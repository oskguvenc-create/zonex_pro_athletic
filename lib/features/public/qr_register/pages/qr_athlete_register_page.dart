import 'package:flutter/material.dart';
import '../controllers/qr_athlete_register_controller.dart';

class QrAthleteRegisterPage extends StatefulWidget {
  const QrAthleteRegisterPage({super.key});

  @override
  State<QrAthleteRegisterPage> createState() => _QrAthleteRegisterPageState();
}

class _QrAthleteRegisterPageState extends State<QrAthleteRegisterPage> {
  final _c = QrAthleteRegisterController();

  final _first = TextEditingController();
  final _last = TextEditingController();
  final _phone = TextEditingController();
  final _email = TextEditingController();

  String _teamId = 'U11';
  String _position = 'Kaleci';
  String _foot = 'Sağ';

  bool _loading = false;
  String? _msg;

  static const teams = ['U11','U12','U13','U14','U15','U16','U17','U19','A Takım'];
  static const positions = ['Kaleci','Defans','Orta Saha','Forvet'];
  static const feet = ['Sağ','Sol','İki Ayak'];

  @override
  void dispose() {
    _first.dispose();
    _last.dispose();
    _phone.dispose();
    _email.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    setState(() { _loading = true; _msg = null; });
    try {
      await _c.submit(
        firstName: _first.text,
        lastName: _last.text,
        phone: _phone.text,
        email: _email.text,
        teamId: _teamId,
        position: _position,
        dominantFoot: _foot,
      );
      setState(() => _msg = 'Başvuru gönderildi. Admin/Antrenör onayı bekleniyor.');
    } catch (e) {
      setState(() => _msg = e.toString());
    } finally {
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sporcu Kayıt')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(controller: _first, decoration: const InputDecoration(labelText: 'Ad')),
          const SizedBox(height: 10),
          TextField(controller: _last, decoration: const InputDecoration(labelText: 'Soyad')),
          const SizedBox(height: 10),
          TextField(controller: _phone, decoration: const InputDecoration(labelText: 'Telefon')),
          const SizedBox(height: 10),
          TextField(controller: _email, decoration: const InputDecoration(labelText: 'E-posta')),
          const SizedBox(height: 14),

          DropdownButtonFormField<String>(
            value: _teamId,
            items: teams.map((t) => DropdownMenuItem(value: t, child: Text(t))).toList(),
            onChanged: (v) => setState(() => _teamId = v ?? _teamId),
            decoration: const InputDecoration(labelText: 'Takım'),
          ),
          const SizedBox(height: 10),
          DropdownButtonFormField<String>(
            value: _position,
            items: positions.map((t) => DropdownMenuItem(value: t, child: Text(t))).toList(),
            onChanged: (v) => setState(() => _position = v ?? _position),
            decoration: const InputDecoration(labelText: 'Mevkii'),
          ),
          const SizedBox(height: 10),
          DropdownButtonFormField<String>(
            value: _foot,
            items: feet.map((t) => DropdownMenuItem(value: t, child: Text(t))).toList(),
            onChanged: (v) => setState(() => _foot = v ?? _foot),
            decoration: const InputDecoration(labelText: 'Kullandığı Ayak'),
          ),
          const SizedBox(height: 16),

          SizedBox(
            height: 46,
            child: ElevatedButton(
              onPressed: _loading ? null : _submit,
              child: _loading
                  ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2))
                  : const Text('Başvuruyu Gönder'),
            ),
          ),
          if (_msg != null) ...[
            const SizedBox(height: 12),
            Text(_msg!, style: TextStyle(color: _msg!.startsWith('Başvuru') ? Colors.green : Colors.red)),
          ]
        ],
      ),
    );
  }
}
