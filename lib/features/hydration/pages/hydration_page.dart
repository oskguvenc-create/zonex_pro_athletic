import 'package:flutter/material.dart';
import '../widgets/urine_color_grid.dart';

class HydrationPage extends StatelessWidget {
  const HydrationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7FB),
      appBar: AppBar(
        title: const Text('Hydration'),
        centerTitle: false,
      ),
      body: const Padding(
        padding: EdgeInsets.all(16),
        child: UrineColorGrid(),
      ),
    );
  }
}
