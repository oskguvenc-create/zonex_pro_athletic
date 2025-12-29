import 'package:flutter/material.dart';

class UrineColorGrid extends StatelessWidget {
  const UrineColorGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    int crossAxisCount = 4;
    if (width < 900) crossAxisCount = 3;
    if (width < 600) crossAxisCount = 2;

    return GridView.builder(
      padding: const EdgeInsets.only(bottom: 24),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 1.1, // 🔴 BURASI KRİTİK
      ),
      itemCount: 8,
      itemBuilder: (context, index) {
        return _UrineColorCard(index: index);
      },
    );
  }
}

class _UrineColorCard extends StatelessWidget {
  final int index;
  const _UrineColorCard({required this.index});

  @override
  Widget build(BuildContext context) {
    final colors = [
      const Color(0xFFFFFDE7),
      const Color(0xFFFFF9C4),
      const Color(0xFFFFF59D),
      const Color(0xFFFFF176),
      const Color(0xFFFFEE58),
      const Color(0xFFFFD54F),
      const Color(0xFFFFA726),
      const Color(0xFFFB8C00),
    ];

    return Container(
      decoration: BoxDecoration(
        color: colors[index],
        borderRadius: BorderRadius.circular(16),
      ),
      alignment: Alignment.center,
      child: const Text(
        'Level',
        style: TextStyle(
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
