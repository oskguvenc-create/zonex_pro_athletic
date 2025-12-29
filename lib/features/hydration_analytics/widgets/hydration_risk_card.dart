import 'package:flutter/material.dart';
import '../models/hydration_risk_result.dart';

class HydrationRiskCard extends StatelessWidget {
  final HydrationRiskResult data;

  const HydrationRiskCard({super.key, required this.data});

  Color get color {
    switch (data.riskLevel) {
      case 'HIGH':
        return Colors.red;
      case 'MEDIUM':
        return Colors.orange;
      default:
        return Colors.green;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: color.withOpacity(0.15),
      child: ListTile(
        title: Text(
          data.athleteName,
          style: const TextStyle(color: Colors.white),
        ),
        subtitle: Text(
          data.aiComment,
          style: const TextStyle(color: Colors.white70),
        ),
        trailing: Text(
          data.avgLevel.toStringAsFixed(1),
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
