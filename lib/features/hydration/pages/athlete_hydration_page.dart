import 'package:flutter/material.dart';
import '../models/hydration_log.dart';
import '../services/hydration_service.dart';

class AthleteHydrationPage extends StatefulWidget {
  final String athleteId;
  final String teamId;

  const AthleteHydrationPage({
    super.key,
    required this.athleteId,
    required this.teamId,
  });

  @override
  State<AthleteHydrationPage> createState() => _AthleteHydrationPageState();
}

class _AthleteHydrationPageState extends State<AthleteHydrationPage> {
  int _urineLevel = 4;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0F1A),
      appBar: AppBar(title: const Text('Hydration Check')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Urine Color Scale (1–8)',
              style: TextStyle(color: Colors.white, fontSize: 16),
            ),
            const SizedBox(height: 16),

            Slider(
              min: 1,
              max: 8,
              divisions: 7,
              value: _urineLevel.toDouble(),
              label: _urineLevel.toString(),
              onChanged: (v) => setState(() => _urineLevel = v.round()),
            ),

            const SizedBox(height: 32),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _submit,
                child: const Text('Submit'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _submit() async {
    final log = HydrationLog(
      athleteId: widget.athleteId,
      teamId: widget.teamId,
      urineLevel: _urineLevel,
      waterLiters: _estimateWater(_urineLevel),
      date: DateTime.now(),
    );

    await HydrationService.submitHydration(log);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Hydration saved')),
      );
    }
  }

  double _estimateWater(int level) {
    if (level <= 2) return 3.0;
    if (level <= 4) return 2.2;
    if (level <= 6) return 1.6;
    return 1.0;
  }
}
