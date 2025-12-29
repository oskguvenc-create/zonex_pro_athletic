import 'package:flutter/material.dart';

enum HydrationRange { daily, weekly, monthly }

class HydrationTrendToggle extends StatelessWidget {
  final HydrationRange value;
  final ValueChanged<HydrationRange> onChanged;

  const HydrationTrendToggle({
    super.key,
    required this.value,
    required this.onChanged,
  });

  Widget _btn(String label, HydrationRange v) {
    final selected = value == v;

    return GestureDetector(
      onTap: () => onChanged(v),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? Colors.cyan : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.cyan.withOpacity(0.4)),
          boxShadow: selected
              ? [
                  BoxShadow(
                    color: Colors.cyan.withOpacity(0.6),
                    blurRadius: 12,
                  )
                ]
              : [],
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? Colors.black : Colors.white70,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _btn('Daily', HydrationRange.daily),
        const SizedBox(width: 8),
        _btn('Weekly', HydrationRange.weekly),
        const SizedBox(width: 8),
        _btn('Monthly', HydrationRange.monthly),
      ],
    );
  }
}
