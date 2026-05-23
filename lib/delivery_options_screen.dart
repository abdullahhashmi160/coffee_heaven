import 'package:flutter/material.dart';

class DeliveryOptionsScreen extends StatelessWidget {
  const DeliveryOptionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Delivery Options')),
      body: Center(child: TextField(decoration: InputDecoration(labelText: 'Address'))),
    );
  }
}