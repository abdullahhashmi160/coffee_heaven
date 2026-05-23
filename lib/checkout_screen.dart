// screens/checkout_screen.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/cart_provider.dart';
import '../widgets/custom_bottom_navigation_bar.dart';
import 'order_confirmation_screen.dart';

const Color kDarkBrown = Color(0xFF6D4C41);
const Color kWhite = Colors.white;
const Color kBeige = Color(0xFFC8A484);
const Color kLightGray = Color(0xFFF2F2F2);

enum PaymentMethod { cod, creditCard, jazzCash, easyPaisa }

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();
  final _cardNumberController = TextEditingController();
  final _cardExpiryController = TextEditingController();
  final _cardCVVController = TextEditingController();

  bool _isLoading = false;
  PaymentMethod _paymentMethod = PaymentMethod.cod;

  @override
  void initState() {
    super.initState();
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      _nameController.text = user.displayName ?? '';
    }
  }

  Future<void> _placeOrder() async {
    if (!_formKey.currentState!.validate()) return;

    if (_paymentMethod == PaymentMethod.creditCard) {
      if (_cardNumberController.text.trim().length < 16 ||
          _cardExpiryController.text.trim().isEmpty ||
          _cardCVVController.text.trim().length < 3) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please fill all card details')),
        );
        return;
      }
    }

    setState(() => _isLoading = true);

    final user = FirebaseAuth.instance.currentUser;
    final cart = Provider.of<CartProvider>(context, listen: false);

    if (user == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please log in to continue')),
      );
      Navigator.pushNamed(context, '/login');
      setState(() => _isLoading = false);
      return;
    }

    try {
      // Convert CartItem objects to plain maps for Firestore
      final List<Map<String, dynamic>> itemsData = cart.items.map((item) {
        return {
          'name': item.name,
          'price': item.price,
          'quantity': item.quantity,
          'imageUrl': item.imageUrl,
        };
      }).toList();

      // Prepare order data for confirmation screen
      final orderData = {
        'orderId': DateTime.now().millisecondsSinceEpoch.toString(),
        'date': '${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}',
        'items': cart.items, // Keep original CartItem list for confirmation screen
        'total': cart.totalAmount,
        'deliveryName': _nameController.text.trim(),
        'deliveryPhone': _phoneController.text.trim(),
        'deliveryAddress': _addressController.text.trim(),
        'paymentMethod': _paymentMethod.toString().split('.').last.replaceAll('_', ' ').toUpperCase(),
      };

      // Save to Firestore using plain data
      await FirebaseFirestore.instance.collection('orders').add({
        'userId': user.uid,
        'userEmail': user.email,
        'userName': _nameController.text.trim(),
        'deliveryName': _nameController.text.trim(),
        'deliveryPhone': _phoneController.text.trim(),
        'deliveryAddress': _addressController.text.trim(),
        'paymentMethod': _paymentMethod.toString().split('.').last.replaceAll('_', ' ').toUpperCase(),
        'items': itemsData, // Plain maps — Firestore accepts this
        'totalAmount': cart.totalAmount,
        'timestamp': FieldValue.serverTimestamp(),
        'status': 'pending',
      });

      // Clear cart
      cart.clearCart();

      // Show success toast
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Order placed successfully!'),
          backgroundColor: Colors.green,
        ),
      );

      // Navigate to confirmation with dynamic data
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => OrderConfirmationScreen(orderData: orderData),
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error placing order: $e'), backgroundColor: Colors.red),
      );
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _cardNumberController.dispose();
    _cardExpiryController.dispose();
    _cardCVVController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);

    return Scaffold(
      backgroundColor: kBeige,
      appBar: AppBar(
        backgroundColor: kDarkBrown,
        title: const Text('Checkout', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true,
        elevation: 0,
      ),
      body: cart.items.isEmpty
          ? Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.shopping_cart_outlined, size: 120, color: kDarkBrown.withOpacity(0.5)),
            const SizedBox(height: 20),
            Text('Your cart is empty', style: TextStyle(fontSize: 24, color: kDarkBrown)),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Add Items'),
            ),
          ],
        ),
      )
          : SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Delivery Address', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: kDarkBrown)),
              const SizedBox(height: 20),

              TextFormField(
                controller: _nameController,
                decoration: _inputDecoration('Full Name', Icons.person_outline),
                validator: (value) => value!.trim().isEmpty ? 'Required' : null,
              ),
              const SizedBox(height: 16),

              TextFormField(
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                decoration: _inputDecoration('Phone Number', Icons.phone),
                validator: (value) => value!.trim().isEmpty ? 'Required' : null,
              ),
              const SizedBox(height: 16),

              TextFormField(
                controller: _addressController,
                maxLines: 3,
                decoration: _inputDecoration('Delivery Address', Icons.location_on),
                validator: (value) => value!.trim().isEmpty ? 'Required' : null,
              ),

              const SizedBox(height: 40),

              // Payment Method
              Text('Payment Method', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: kDarkBrown)),
              const SizedBox(height: 20),

              _paymentOption(title: 'Cash on Delivery', icon: Icons.money, value: PaymentMethod.cod),
              _paymentOption(title: 'Credit/Debit Card', icon: Icons.credit_card, value: PaymentMethod.creditCard),
              _paymentOption(title: 'JazzCash', icon: Icons.account_balance_wallet, value: PaymentMethod.jazzCash),
              _paymentOption(title: 'EasyPaisa', icon: Icons.account_balance_wallet, value: PaymentMethod.easyPaisa),

              // Card Details
              if (_paymentMethod == PaymentMethod.creditCard) ...[
                const SizedBox(height: 20),
                TextFormField(
                  controller: _cardNumberController,
                  keyboardType: TextInputType.number,
                  decoration: _inputDecoration('Card Number (16 digits)', Icons.credit_card),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _cardExpiryController,
                        decoration: _inputDecoration('MM/YY', Icons.date_range),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: TextFormField(
                        controller: _cardCVVController,
                        keyboardType: TextInputType.number,
                        decoration: _inputDecoration('CVV', Icons.lock),
                      ),
                    ),
                  ],
                ),
              ],

              const SizedBox(height: 40),

              // Order Summary
              Text('Order Summary', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: kDarkBrown)),
              const SizedBox(height: 20),
              ...cart.items.map((item) => _orderItemCard(item)),
              const Divider(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Total Amount', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                  Text('\$${cart.totalAmount.toStringAsFixed(2)}', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: kDarkBrown)),
                ],
              ),

              const SizedBox(height: 50),

              // Confirm Button
              SizedBox(
                width: double.infinity,
                height: 60,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _placeOrder,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kDarkBrown,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  ),
                  child: _isLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text('Place Order', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: CustomBottomNavigationBar(current: 'cart'),
    );
  }

  Widget _paymentOption({required String title, required IconData icon, required PaymentMethod value}) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: RadioListTile<PaymentMethod>(
        title: Row(
          children: [
            Icon(icon, color: kDarkBrown),
            const SizedBox(width: 16),
            Text(title, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
          ],
        ),
        value: value,
        groupValue: _paymentMethod,
        onChanged: (val) => setState(() => _paymentMethod = val!),
        activeColor: kDarkBrown,
      ),
    );
  }

  Widget _orderItemCard(CartItem item) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.network(
            item.imageUrl,
            width: 60,
            height: 60,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => Container(
              color: kLightGray,
              child: Icon(Icons.local_cafe, size: 40, color: kDarkBrown),
            ),
          ),
        ),
        title: Text(item.name),
        subtitle: Text('\$${item.price.toStringAsFixed(2)} × ${item.quantity}'),
        trailing: Text('\$${(item.price * item.quantity).toStringAsFixed(2)}', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
    );
  }

  InputDecoration _inputDecoration(String hint, IconData icon) {
    return InputDecoration(
      filled: true,
      fillColor: Colors.white,
      hintText: hint,
      prefixIcon: Icon(icon, color: kDarkBrown),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide(color: kDarkBrown, width: 2)),
      contentPadding: const EdgeInsets.symmetric(vertical: 18, horizontal: 20),
    );
  }
}