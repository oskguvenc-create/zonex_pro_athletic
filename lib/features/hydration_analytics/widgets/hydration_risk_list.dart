import 'package:flutter/material.dart';
import '../models/hydration_risk_item.dart';

class HydrationRiskList extends StatelessWidget {
  final List<HydrationRiskItem> items;

  const HydrationRiskList({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: items.map((item) {
        final isHigh = item.riskLevel == 'HIGH';

        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.grey.shade900,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isHigh ? Colors.redAccent : Colors.orangeAccent,
              width: 1.2,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    item.athleteName,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    item.riskLevel,
                    style: TextStyle(
                      color: isHigh ? Colors.redAccent : Colors.orangeAccent,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                item.reason,
                style: TextStyle(color: Colors.grey.shade300),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
