import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class PerformanceTopBar extends StatelessWidget {
  const PerformanceTopBar({super.key});

  @override
  Widget build(BuildContext context) {
    final now = DateFormat('dd MMM yyyy • HH:mm').format(DateTime.now());

    return Container(
      height: 64,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0xFF020617),
            Color(0xFF020617),
          ],
        ),
      ),
      child: Row(
        children: [
          const Text(
            'Performance Dashboard',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const Spacer(),
          Text(
            now,
            style: const TextStyle(color: Colors.white60),
          ),
          const SizedBox(width: 16),
          const CircleAvatar(
            radius: 16,
            backgroundColor: Colors.blue,
            child: Icon(Icons.person, color: Colors.white, size: 18),
          ),
        ],
      ),
    );
  }
}
