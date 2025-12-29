import 'package:flutter/material.dart';

class HydrationTrendChart extends StatelessWidget {
  const HydrationTrendChart({super.key});

  @override
  Widget build(BuildContext context) {
    // Dummy hydration scores (1–8)
    final data = [3, 4, 5, 6, 5, 4, 6];

    return Container(
      height: 260,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Hydration Trend (Last 7 Days)',
            style: TextStyle(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: data.map((v) {
                Color color;
                if (v >= 6) {
                  color = Colors.green;
                } else if (v >= 4) {
                  color = Colors.orange;
                } else {
                  color = Colors.red;
                }

                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(v.toString()),
                        const SizedBox(height: 4),
                        Container(
                          height: v * 20,
                          decoration: BoxDecoration(
                            color: color,
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
