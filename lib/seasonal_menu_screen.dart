import 'package:flutter/material.dart';

class SeasonalMenuScreen extends StatelessWidget {
  const SeasonalMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = ['Pumpkin Spice - 4'];
    return Scaffold(
      appBar: AppBar(title: const Text('Seasonal Menu')),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (ctx, index) => ListTile(title: Text(items[index])),
      ),
    );
  }
}