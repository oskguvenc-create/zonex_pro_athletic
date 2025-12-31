import 'package:flutter/material.dart';

import '../../../core/services/app_user_service.dart';
import '../../../core/models/app_user.dart';
import '../services/attendance_service.dart';
import '../../players/services/athlete_service.dart';

class AttendancePage extends StatefulWidget {
  const AttendancePage({super.key});

  @override
  State<AttendancePage> createState() => _AttendancePageState();
}

class _AttendancePageState extends State<AttendancePage> {
  AppUser? me;
  DateTime selectedDate = DateTime.now();

  @override
  void initState() {
    super.initState();
    AppUserService.instance.getCurrentUserProfile().then((user) {
      setState(() => me = user);
    });
  }

  @override
  Widget build(BuildContext context) {
    if (me == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Attendance'),
        actions: [
          IconButton(
            icon: const Icon(Icons.calendar_today),
            onPressed: () async {
              final picked = await showDatePicker(
                context: context,
                initialDate: selectedDate,
                firstDate: DateTime(2020),
                lastDate: DateTime(2035),
              );
              if (picked != null) {
                setState(() => selectedDate = picked);
              }
            },
          ),
        ],
      ),
      body: StreamBuilder(
        stream: AthleteService.instance.streamAthletesForUser(
          currentUser: me!,
          activeOnly: true,
        ),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final athletes = snapshot.data!;
          if (athletes.isEmpty) {
            return const Center(child: Text('No athletes found'));
          }

          return ListView.separated(
            itemCount: athletes.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (context, index) {
              final athlete = athletes[index];
              return ListTile(
                title: Text(athlete.name),
                subtitle: Text('Team: '),
                trailing: PopupMenuButton<AttendanceStatus>(
                  onSelected: (status) async {
                    await AttendanceService.instance.mark(
                      me: me!,
                      athleteId: athlete.id,
                      teamId: athlete.teamId,
                      date: selectedDate,
                      status: status,
                    );
                  },
                  itemBuilder: (_) => const [
                    PopupMenuItem(
                      value: AttendanceStatus.present,
                      child: Text('Present'),
                    ),
                    PopupMenuItem(
                      value: AttendanceStatus.absent,
                      child: Text('Absent'),
                    ),
                    PopupMenuItem(
                      value: AttendanceStatus.excused,
                      child: Text('Excused'),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}

