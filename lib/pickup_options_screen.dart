import 'package:flutter/material.dart';

class PickupOptionsScreen extends StatelessWidget {
  const PickupOptionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pickup Options')),
      body: Center(
        child: ElevatedButton(onPressed: () {}, child: const Text('In-Store Pickup')),
      ),
    );
  }
}