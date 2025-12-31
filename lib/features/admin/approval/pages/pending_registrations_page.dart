import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '../controllers/admin_approval_controller.dart';

class PendingRegistrationsPage extends StatelessWidget {
  const PendingRegistrationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = AdminApprovalController();

    return Scaffold(
      appBar: AppBar(title: const Text('Bekleyen Kayýtlar')),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('pending_registrations')
            .where('status', isEqualTo: 'pending')
            .snapshots(),
        builder: (context, snap) {
          if (!snap.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final docs = snap.data!.docs;

          if (docs.isEmpty) {
            return const Center(child: Text('Bekleyen kayýt yok.'));
          }

          return ListView(
            children: docs.map((doc) {
              final d = doc.data() as Map<String, dynamic>;
              final p = d['personal'];

              return Card(
                child: ListTile(
                  title: Text(' '),
                  subtitle: Text('Rol: '),
                  trailing: IconButton(
                    icon: const Icon(Icons.check, color: Colors.green),
                    onPressed: () async {
                      await controller.approve(doc.id);

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Kullanýcý oluþturuldu'),
                        ),
                      );
                    },
                  ),
                ),
              );
            }).toList(),
          );
        },
      ),
    );
  }
}
