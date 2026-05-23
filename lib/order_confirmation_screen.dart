// screens/order_confirmation_screen.dart
import 'package:flutter/material.dart';
import '../widgets/custom_bottom_navigation_bar.dart';
import '../models/cart_provider.dart';

const Color kDarkBrown = Color(0xFF6D4C41);
const Color kWhite = Colors.white;
const Color kBeige = Color(0xFFC8A484);

class OrderConfirmationScreen extends StatelessWidget {
  final Map<String, dynamic> orderData;

  const OrderConfirmationScreen({super.key, required this.orderData});

  @override
  Widget build(BuildContext context) {
    final items = orderData['items'] as List<CartItem>;
    final total = orderData['total'] as double;

    return Scaffold(
      backgroundColor: kBeige,
      appBar: AppBar(
        backgroundColor: kDarkBrown,
        title: const Text(
          'Order Confirmed',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0,
        automaticallyImplyLeading: false,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(30),
          child: Column(
            children: [
              // Success Icon
              Icon(Icons.check_circle_outline, size: 150, color: Colors.green[600]),
              const SizedBox(height: 30),

              // Thank You
              Text(
                'Thank You!',
                style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: kDarkBrown),
              ),
              const SizedBox(height: 16),
              Text(
                'Your order has been successfully placed',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 20, color: kDarkBrown.withOpacity(0.9)),
              ),
              const SizedBox(height: 10),
              Text(
                'We\'ve sent a confirmation to your email.\nYour coffee is being prepared with love!',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: kDarkBrown.withOpacity(0.7), height: 1.5),
              ),

              const SizedBox(height: 50),

              // Order Details Card
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: kWhite,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 15, offset: const Offset(0, 8))],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.receipt_long, color: kDarkBrown, size: 28),
                        const SizedBox(width: 12),
                        Text('Order Details', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: kDarkBrown)),
                      ],
                    ),
                    const SizedBox(height: 20),

                    _detailRow('Order ID', orderData['orderId']),
                    _detailRow('Date', orderData['date']),
                    _detailRow('Delivery To', orderData['deliveryName']),
                    _detailRow('Phone', orderData['deliveryPhone']),
                    _detailRow('Address', orderData['deliveryAddress']),
                    _detailRow('Payment Method', orderData['paymentMethod']),
                    const SizedBox(height: 20),

                    Text('Items Ordered', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: kDarkBrown)),
                    const SizedBox(height: 10),
                    ...items.map((item) => _itemRow(item.name, 'x${item.quantity}', '\$${(item.price * item.quantity).toStringAsFixed(2)}')),
                    const Divider(),
                    _detailRow('Total Paid', '\$${total.toStringAsFixed(2)}', isBold: true),
                  ],
                ),
              ),

              const SizedBox(height: 60),

              // Buttons
              SizedBox(
                width: double.infinity,
                height: 60,
                child: ElevatedButton(
                  onPressed: () => Navigator.pushNamedAndRemoveUntil(context, '/main', (route) => false),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kDarkBrown,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  ),
                  child: const Text('Continue Shopping', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                height: 60,
                child: OutlinedButton(
                  onPressed: () => Navigator.pushNamed(context, '/order_history'),
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: kDarkBrown, width: 2),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  ),
                  child: Text('View Order History', style: TextStyle(fontSize: 18, color: kDarkBrown, fontWeight: FontWeight.bold)),
                ),
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
      bottomNavigationBar: CustomBottomNavigationBar(current: 'home'),
    );
  }

  Widget _detailRow(String label, String value, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(fontSize: 16, color: kDarkBrown.withOpacity(0.8))),
          Text(
            value,
            style: TextStyle(fontSize: 16, fontWeight: isBold ? FontWeight.bold : FontWeight.normal, color: kDarkBrown),
          ),
        ],
      ),
    );
  }

  Widget _itemRow(String name, String quantity, String price) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Expanded(child: Text('$name $quantity', style: TextStyle(fontSize: 16, color: kDarkBrown))),
          Text(price, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: kDarkBrown)),
        ],
      ),
    );
  }
}