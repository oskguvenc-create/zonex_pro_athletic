import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '../controllers/pending_registrations_controller.dart';

class PendingRegistrationsPage extends StatelessWidget {
  const PendingRegistrationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = PendingRegistrationsController();

    return Scaffold(
      appBar: AppBar(title: const Text('Bekleyen Kayıtlar')),
      body: StreamBuilder<QuerySnapshot>(
        stream: controller.streamPending(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text('Bekleyen kayıt yok.'));
          }

          return ListView(
            children: snapshot.data!.docs.map((doc) {
              final data = doc.data() as Map<String, dynamic>;
              final personal = data['personal'] ?? {};
              final role = data['role'] ?? '';

              final name =
                  (personal['firstName'] ?? '') + ' ' + (personal['lastName'] ?? '');

              return Card(
                margin: const EdgeInsets.all(12),
                child: ListTile(
                  title: Text(name.trim().isEmpty ? '(İsimsiz)' : name),
                  subtitle: Text('Rol: ' + role),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.close, color: Colors.red),
                        onPressed: () => controller.reject(doc.id),
                      ),
                      IconButton(
                        icon: const Icon(Icons.check, color: Colors.green),
                        onPressed: () => controller.approve(doc.id),
                      ),
                    ],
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
