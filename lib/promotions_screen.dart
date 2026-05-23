import 'package:flutter/material.dart';

class PromotionsScreen extends StatelessWidget {
  const PromotionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final promos = ['20% Off', 'Free Pastry'];
    return Scaffold(
      appBar: AppBar(title: const Text('Promotions')),
      body: ListView.builder(
        itemCount: promos.length,
        itemBuilder: (ctx, index) => ListTile(title: Text(promos[index])),
      ),
    );
  }
}