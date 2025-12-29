import 'package:flutter/material.dart';

class ModulePlaceholderPage extends StatelessWidget {
  final String title;

  const ModulePlaceholderPage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Text(
          ' module is under construction',
          style: Theme.of(context).textTheme.titleMedium,
        ),
      ),
    );
  }
}
