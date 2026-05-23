import 'package:flutter/material.dart';

class CustomizeItemScreen extends StatelessWidget {
  const CustomizeItemScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Customize')),
      body: Center(
        child: Column(
          children: [
            const Text('Size: Small/Medium/Large'),
            ElevatedButton(onPressed: () {}, child: const Text('Add Milk')),
            ElevatedButton(onPressed: () => Navigator.pop(context), child: const Text('Done')),
          ],
        ),
      ),
    );
  }
}