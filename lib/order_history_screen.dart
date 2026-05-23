// screens/order_history_screen.dart
import 'package:flutter/material.dart';
import '../widgets/custom_bottom_navigation_bar.dart';

const Color kDarkBrown = Color(0xFF6D4C41);
const Color kWhite = Colors.white;

class OrderHistoryScreen extends StatelessWidget {
  const OrderHistoryScreen({super.key});

  // Fixed: Added 'const' to each map and the list itself
  final List<Map<String, String>> orders = const [
    const {'id': '#1234', 'date': 'Dec 10', 'total': '\$12.50', 'status': 'Delivered'},
    const {'id': '#1233', 'date': 'Dec 8', 'total': '\$8.00', 'status': 'Delivered'},
    const {'id': '#1232', 'date': 'Dec 5', 'total': '\$15.75', 'status': 'Delivered'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kWhite,
      appBar: AppBar(
        backgroundColor: kDarkBrown,
        title: const Text('Order History', style: TextStyle(color: Colors.white)),
        centerTitle: true,
      ),
      body: orders.isEmpty
          ? const Center(
          child: Text('No orders yet', style: TextStyle(fontSize: 18, color: Colors.grey)))
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: orders.length,
        itemBuilder: (context, index) {
          final order = orders[index];
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              leading: Icon(Icons.receipt_long, color: kDarkBrown, size: 40),
              title: Text('Order ${order['id']}', style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('${order['date']} • ${order['total']}'),
              trailing: Chip(
                label: Text(order['status']!, style: const TextStyle(color: Colors.white)),
                backgroundColor: Colors.green,
              ),
              onTap: () => Navigator.pushNamed(context, '/order_tracking'),
            ),
          );
        },
      ),
      bottomNavigationBar: const CustomBottomNavigationBar(current: 'profile'),
    );
  }
}