import 'package:flutter/material.dart';

import '../../../../core/services/app_user_service.dart';
import '../../../../core/models/app_user.dart';
import '../../../players/services/athlete_service.dart';

class AdminPlayersPage extends StatefulWidget {
  const AdminPlayersPage({super.key});

  @override
  State<AdminPlayersPage> createState() => _AdminPlayersPageState();
}

class _AdminPlayersPageState extends State<AdminPlayersPage> {
  AppUser? _me;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadMe();
  }

  Future<void> _loadMe() async {
    try {
      final me = await AppUserService.instance.getCurrentUserProfile();
      setState(() {
        _me = me;
        _error = null;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final me = _me;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Players'),
        actions: [
          IconButton(
            onPressed: _loadMe,
            icon: const Icon(Icons.refresh),
            tooltip: 'Refresh',
          ),
        ],
      ),
      body: _error != null
          ? Center(child: Text(_error!))
          : me == null
              ? const Center(child: CircularProgressIndicator())
              : _PlayersBody(me: me),
      floatingActionButton: me == null
          ? null
          : FloatingActionButton(
              onPressed: () => _openAddDialog(context, me),
              child: const Icon(Icons.person_add),
            ),
    );
  }

  Future<void> _openAddDialog(BuildContext context, AppUser me) async {
    final nameCtrl = TextEditingController();
    final posCtrl = TextEditingController();
    final heightCtrl = TextEditingController();
    final weightCtrl = TextEditingController();

    // Admin -> teamId sor (basit input), Coach -> ilk teamId sabit
    final teamCtrl = TextEditingController(
      text: me.role == 'coach' ? (me.teamIds.isNotEmpty ? me.teamIds.first : '') : '',
    );

    final res = await showDialog<bool>(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: const Text('Add Athlete'),
          content: SingleChildScrollView(
            child: Column(
              children: [
                if (me.role == 'admin')
                  TextField(
                    controller: teamCtrl,
                    decoration: const InputDecoration(labelText: 'teamId'),
                  )
                else
                  TextField(
                    controller: teamCtrl,
                    readOnly: true,
                    decoration: const InputDecoration(labelText: 'teamId'),
                  ),
                TextField(
                  controller: nameCtrl,
                  decoration: const InputDecoration(labelText: 'Name'),
                ),
                TextField(
                  controller: posCtrl,
                  decoration: const InputDecoration(labelText: 'Position'),
                ),
                TextField(
                  controller: heightCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'Height (cm)'),
                ),
                TextField(
                  controller: weightCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'Weight (kg)'),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
            ElevatedButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Save')),
          ],
        );
      },
    );

    if (res != true) return;

    final teamId = teamCtrl.text.trim();
    final name = nameCtrl.text.trim();
    final pos = posCtrl.text.trim();
    final h = int.tryParse(heightCtrl.text.trim()) ?? 0;
    final w = int.tryParse(weightCtrl.text.trim()) ?? 0;

    if (teamId.isEmpty || name.isEmpty) {
      return;
    }

    await AthleteService.instance.addAthlete(
      actor: me,
      teamId: teamId,
      name: name,
      position: pos,
      heightCm: h,
      weightKg: w,
    );
  }
}

class _PlayersBody extends StatelessWidget {
  final AppUser me;

  const _PlayersBody({required this.me});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<Athlete>>(
      stream: AthleteService.instance.streamAthletesForUser(currentUser: me, activeOnly: true),
      builder: (context, snap) {
        if (snap.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snap.hasError) {
          return Center(child: Text(snap.error.toString()));
        }

        final items = snap.data ?? const <Athlete>[];
        if (items.isEmpty) {
          return const Center(child: Text('No athletes found.'));
        }

        return ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: items.length,
          separatorBuilder: (_, __) => const Divider(height: 1),
          itemBuilder: (context, i) {
            final a = items[i];
            return ListTile(
              title: Text(a.name),
              subtitle: Text('teamId:  • position:  • cm / kg'),
              trailing: IconButton(
                icon: const Icon(Icons.block),
                tooltip: 'Deactivate',
                onPressed: () async {
                  await AthleteService.instance.deactivateAthlete(actor: me, athlete: a);
                },
              ),
            );
          },
        );
      },
    );
  }
}
