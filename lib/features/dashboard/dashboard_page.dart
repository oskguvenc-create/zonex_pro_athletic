import 'package:flutter/material.dart';
import 'dashboard_grid.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent, // ?? BU SATIR ŞART
      appBar: AppBar(
        title: const Text('ZoneX Pro Dashboard'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Column(
        children: const [
          _AiInsightBar(),
          Expanded(child: DashboardGrid()),
        ],
      ),
    );
  }
}

class _AiInsightBar extends StatelessWidget {
  const _AiInsightBar();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.15),
        border: Border(
          bottom: BorderSide(color: Colors.white.withOpacity(0.08)),
        ),
      ),
      child: Row(
        children: const [
          Icon(Icons.auto_awesome, size: 18),
          SizedBox(width: 8),
          Text('AI Insight'),
          SizedBox(width: 12),
          Chip(label: Text('Risk: Medium')),
        ],
      ),
    );
  }
}
