import 'package:flutter/material.dart';
import '../controllers/qr_coach_register_controller.dart';

class QrCoachRegisterPage extends StatefulWidget {
  const QrCoachRegisterPage({super.key});

  @override
  State<QrCoachRegisterPage> createState() => _QrCoachRegisterPageState();
}

class _QrCoachRegisterPageState extends State<QrCoachRegisterPage> {
  final _c = QrCoachRegisterController();

  final _first = TextEditingController();
  final _last = TextEditingController();
  final _phone = TextEditingController();
  final _email = TextEditingController();

  final Set<String> _selectedTeams = {'U11'};
  String _job = 'Teknik Sorumlu';

  bool _loading = false;
  String? _msg;

  static const teams = ['U11','U12','U13','U14','U15','U16','U17','U19','A Takım'];
  static const jobs = [
    'Teknik Sorumlu',
    'Yardımcı Antrenör',
    'Kaleci Antrenörü',
    'Atletik Performans Antrenörü',
    'Analiz Antrenörü',
    'Fizyoterapist',
    'Masör',
  ];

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
        teamIds: _selectedTeams.toList(),
        jobTitle: _job,
      );
      setState(() => _msg = 'Başvuru gönderildi. Admin onayı bekleniyor.');
    } catch (e) {
      setState(() => _msg = e.toString());
    } finally {
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Antrenör Kayıt')),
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

          const Text('Takımlar', style: TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 6),
          ...teams.map((t) {
            final checked = _selectedTeams.contains(t);
            return CheckboxListTile(
              value: checked,
              title: Text(t),
              onChanged: (v) {
                setState(() {
                  if (v == true) {
                    _selectedTeams.add(t);
                  } else {
                    if (_selectedTeams.length > 1) _selectedTeams.remove(t);
                  }
                });
              },
            );
          }),

          const SizedBox(height: 10),
          DropdownButtonFormField<String>(
            value: _job,
            items: jobs.map((t) => DropdownMenuItem(value: t, child: Text(t))).toList(),
            onChanged: (v) => setState(() => _job = v ?? _job),
            decoration: const InputDecoration(labelText: 'Görev'),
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
