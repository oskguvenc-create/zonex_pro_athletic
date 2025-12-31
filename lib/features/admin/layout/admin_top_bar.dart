import 'dart:async';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class AdminTopBar extends StatefulWidget {
  const AdminTopBar({super.key});

  @override
  State<AdminTopBar> createState() => _AdminTopBarState();
}

class _AdminTopBarState extends State<AdminTopBar> {
  late Timer _timer;
  String _time = '';
  String _date = '';

  @override
  void initState() {
    super.initState();
    _updateDateTime();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      _updateDateTime();
    });
  }

  void _updateDateTime() {
    final now = DateTime.now();
    setState(() {
      _time = DateFormat.Hm().format(now);
      _date = DateFormat('dd MMM yyyy').format(now);
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            offset: Offset(0, 2),
          )
        ],
      ),
      child: Row(
        children: [
          const Text(
            'Admin Panel',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const Spacer(),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(_time, style: const TextStyle(fontWeight: FontWeight.bold)),
              Text(_date, style: const TextStyle(fontSize: 12)),
            ],
          ),
          const SizedBox(width: 16),
          const CircleAvatar(
            child: Icon(Icons.person),
          ),
        ],
      ),
    );
  }
}
