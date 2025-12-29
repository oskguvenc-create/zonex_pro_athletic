import 'package:flutter/material.dart';
import '../models/hydration_range.dart';

class HydrationTrendChart extends StatelessWidget {
  final HydrationRange range;

  const HydrationTrendChart({
    super.key,
    required this.range,
  });

  String get _label {
    switch (range) {
      case HydrationRange.daily:
        return 'DAILY hydration trend';
      case HydrationRange.weekly:
        return 'WEEKLY hydration trend';
      case HydrationRange.monthly:
        return 'MONTHLY hydration trend';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 280,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          colors: [
            Color(0xFF14532D),
            Color(0xFF713F12),
            Color(0xFF7F1D1D),
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.4),
            blurRadius: 24,
          ),
        ],
      ),
      alignment: Alignment.center,
      child: Text(
        ' (placeholder)',
        style: const TextStyle(
          color: Colors.white70,
          fontSize: 16,
        ),
      ),
    );
  }
}
