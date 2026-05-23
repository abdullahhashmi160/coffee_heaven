import 'package:flutter/material.dart';

class LoyaltyCardScreen extends StatelessWidget {
  const LoyaltyCardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Loyalty Card')),
      body: const Center(child: Text('Scan to earn points.')),
    );
  }
}