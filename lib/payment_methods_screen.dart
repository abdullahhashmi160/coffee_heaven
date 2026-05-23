import 'package:flutter/material.dart';

class PaymentMethodsScreen extends StatelessWidget {
  const PaymentMethodsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final methods = ['Credit Card', 'PayPal'];
    return Scaffold(
      appBar: AppBar(title: const Text('Payment Methods')),
      body: ListView.builder(
        itemCount: methods.length,
        itemBuilder: (ctx, index) => ListTile(title: Text(methods[index])),
      ),
    );
  }
}