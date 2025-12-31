import 'package:flutter/material.dart';

class QrManagementPage extends StatelessWidget {
  const QrManagementPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('QR & Kayýt Yönetimi')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Kayýt QR Kodlarý',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            Wrap(
              spacing: 24,
              runSpacing: 24,
              children: [
                _qrCard(
                  title: 'Sporcu Kayýt QR',
                  subtitle: 'Athlete kayýt formu',
                  onPressed: () {},
                ),
                _qrCard(
                  title: 'Antrenör Kayýt QR',
                  subtitle: 'Coach kayýt formu',
                  onPressed: () {},
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _qrCard({
    required String title,
    required String subtitle,
    required VoidCallback onPressed,
  }) {
    return Container(
      width: 260,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.white.withOpacity(0.08),
      ),
      child: Column(
        children: [
          const Icon(Icons.qr_code, size: 64),
          const SizedBox(height: 12),
          Text(title, style: const TextStyle(fontSize: 16)),
          const SizedBox(height: 6),
          Text(subtitle, style: const TextStyle(fontSize: 12)),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: onPressed,
            child: const Text('QR Oluþtur'),
          ),
        ],
      ),
    );
  }
}
