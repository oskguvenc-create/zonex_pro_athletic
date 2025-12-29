import 'package:flutter/material.dart';

class UrineColorTile extends StatelessWidget {
  final int index;
  final bool selected;
  final VoidCallback onTap;

  const UrineColorTile({
    super.key,
    required this.index,
    required this.selected,
    required this.onTap,
  });

  static const List<Color> colors = [
    Color(0xFFFFFDE7),
    Color(0xFFFFF9C4),
    Color(0xFFFFF59D),
    Color(0xFFFFEE58),
    Color(0xFFFFEB3B),
    Color(0xFFFFC107),
    Color(0xFFFF9800),
    Color(0xFFF57C00),
  ];

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: colors[index],
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected ? Colors.blue : Colors.transparent,
            width: 2,
          ),
        ),
        child: Center(
          child: Text(
            'Level ',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
